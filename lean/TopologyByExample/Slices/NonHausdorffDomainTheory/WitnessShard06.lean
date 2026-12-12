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
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp22 := (OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp23 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp24 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp30 := (TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp32 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp33 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp35 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp38 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp39 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp40 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp41 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp42 := (TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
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
private noncomputable abbrev sp61 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp62 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp63 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp65 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp66 := TopologyByExample.ClosedExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp67 := TopologyByExample.OpenExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp68 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp69 := (TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp70 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp71 := TopologyByExample.LineWithOrigins Bool
private theorem fact0 : TopologyByExample.TDSpace (sp10) :=
  propLogic64 _ _ _ Shared03.fact1151 Shared02.fact620 («conditional_rule.sum-t-d» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp10)) :=
  propLogic38 _ _ _ Shared02.fact599 («conditional_rule.sum-t1» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic28 _ _ _ Shared02.fact428 («conditional_rule.sum-kc-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp10)) :=
  propLogic28 _ _ _ Shared02.fact431 («conditional_rule.sum-t2» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp10) :=
  propLogic64 _ _ _ Shared02.fact242 Shared02.fact590 («conditional_rule.sum-d-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic64 _ _ _ Shared02.fact432 Shared02.fact623 («conditional_rule.sum-well-filtered» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic38 _ _ _ Shared02.fact619 («conditional_rule.sum-sober» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic28 _ _ _ Shared02.fact422 («conditional_rule.sum-alexandrov» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic28 _ _ _ Shared02.fact429 («conditional_rule.sum-scott» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic28 _ _ _ Shared02.fact421 («conditional_rule.sum-b-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic28 _ _ _ Shared02.fact426 («conditional_rule.sum-c-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic38 _ _ _ Shared02.fact587 («conditional_rule.sum-core-compact» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(CompactSpace (sp10)) :=
  propLogic28 _ _ _ Shared02.fact213 («conditional_rule.sum-compact» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic38 _ _ _ Shared02.fact602 («conditional_rule.sum-locally-compact» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(PrespectralSpace (sp10)) :=
  propLogic28 _ _ _ Shared02.fact217 («conditional_rule.sum-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic28 _ _ _ Shared02.fact207 («conditional_rule.sum-coherent» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic28 _ _ _ Shared02.fact255 («conditional_rule.sum-noetherian» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic28 _ _ _ Shared02.fact433 («conditional_rule.sum-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(Finite (sp10)) :=
  propLogic28 _ _ _ Shared02.fact427 («conditional_rule.sum-finite» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Countable (sp10)) :=
  propLogic28 _ _ _ Shared02.fact233 («conditional_rule.sum-countable» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(FirstCountableTopology (sp10)) :=
  propLogic38 _ _ _ Shared02.fact596 («conditional_rule.sum-first-countable» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(SecondCountableTopology (sp10)) :=
  propLogic38 _ _ _ Shared02.fact618 («conditional_rule.sum-second-countable» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(BaireSpace (sp10)) :=
  propLogic38 _ _ _ Shared02.fact571 («conditional_rule.sum-baire» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : T0Space (sp10) :=
  propLogic64 _ _ _ Shared03.fact1155 Shared02.fact621 («conditional_rule.sum-t0» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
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
  propLogic67 _ _ _ Shared02.fact428 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact27 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic29 _ _ _ fact26 («conditional_rule.sum-kc-space» (X := (sp70)) (Y := (sp53)))
private theorem fact28 : ¬(T2Space (sp53)) :=
  have _h61 : Nonempty (sp71) := condition24
  have _h62 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic28 _ _ _ Shared02.fact431 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact29 : ¬(T2Space (sp22)) :=
  propLogic29 _ _ _ fact28 («conditional_rule.sum-t2» (X := (sp70)) (Y := (sp53)))
private theorem fact30 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  have _h67 : Nonempty (sp71) := condition24
  have _h68 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic70 _ _ _ _ _ Shared03.fact694 («conditional_rule.product-well-filtered-transfers» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic29 _ _ _ fact30 («conditional_rule.sum-well-filtered» (X := (sp70)) (Y := (sp53)))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  have _h73 : Nonempty (sp71) := condition24
  have _h74 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic38 _ _ _ Shared03.fact695 («conditional_rule.product-sober» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact33 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic29 _ _ _ fact32 («conditional_rule.sum-sober» (X := (sp70)) (Y := (sp53)))
private theorem fact34 : ¬(LocallyPathConnectedSpace (sp70)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact35 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp70)))
private theorem fact36 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic35 _ _ _ fact35 («conditional_rule.sum-alexandrov» (X := (sp70)) (Y := (sp53)))
private theorem fact37 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic14 _ _ _ Shared03.fact1149 fact35 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp70)))
private theorem fact38 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic35 _ _ _ fact37 («conditional_rule.sum-scott» (X := (sp70)) (Y := (sp53)))
private theorem fact39 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact40 : TopologyByExample.KCSpace (sp70) :=
  propLogic92 _ _ _ _ _ _ _ _ _ _ Shared03.fact602 fact39 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact41 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact42 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact43 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact44 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact45 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic27 _ _ _ fact42 fact44 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact46 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic19 _ _ fact45 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact47 : ¬(PrespectralSpace (sp70)) :=
  propLogic7 _ _ _ fact40 fact46 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp70)))
private theorem fact48 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp70)))
private theorem fact49 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic35 _ _ _ fact48 («conditional_rule.sum-b-space» (X := (sp70)) (Y := (sp53)))
private theorem fact50 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic14 _ _ _ Shared03.fact1149 fact35 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp70)))
private theorem fact51 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic35 _ _ _ fact50 («conditional_rule.sum-c-space» (X := (sp70)) (Y := (sp53)))
private theorem fact52 : ¬(CompactSpace (sp53)) :=
  have _h107 : Nonempty (sp71) := condition24
  have _h108 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic28 _ _ _ Shared02.fact213 («conditional_rule.product-compact» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact53 : ¬(CompactSpace (sp22)) :=
  propLogic29 _ _ _ fact52 («conditional_rule.sum-compact» (X := (sp70)) (Y := (sp53)))
private theorem fact54 : TopologyByExample.SoberSpace (sp70) :=
  propLogic100 _ _ _ _ _ _ _ _ _ _ Shared03.fact602 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact55 : LocallyCompactSpace (sp70) :=
  propLogic8 _ _ _ fact54 Shared03.fact1140 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp70)))
private theorem fact56 : LocallyCompactSpace (sp53) :=
  propLogic13 _ _ _ Shared03.fact1141 Shared03.fact137 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact57 : LocallyCompactSpace (sp22) :=
  propLogic32 _ _ _ fact55 fact56 («conditional_rule.sum-locally-compact» (X := (sp70)) (Y := (sp53)))
private theorem fact58 : ¬(PrespectralSpace (sp22)) :=
  propLogic35 _ _ _ fact47 («conditional_rule.sum-compact-open-basis» (X := (sp70)) (Y := (sp53)))
private theorem fact59 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h123 : Nonempty (sp71) := condition24
  have _h124 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic80 _ _ _ _ _ Shared02.fact207 («conditional_rule.product-coherent-transfers» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact60 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic29 _ _ _ fact59 («conditional_rule.sum-coherent» (X := (sp70)) (Y := (sp53)))
private theorem fact61 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact62 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact63 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic19 _ _ fact63 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact65 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic35 _ _ _ fact64 («conditional_rule.sum-noetherian» (X := (sp70)) (Y := (sp53)))
private theorem fact66 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic35 _ _ _ fact46 («conditional_rule.sum-zero-dimensional» (X := (sp70)) (Y := (sp53)))
private theorem fact67 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact68 : ¬(Finite (sp70)) :=
  propLogic18 _ _ fact67 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact69 : ¬(Finite (sp22)) :=
  propLogic35 _ _ _ fact68 («conditional_rule.sum-finite» (X := (sp70)) (Y := (sp53)))
private theorem fact70 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact71 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact70 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact72 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact71 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact73 : ¬(Countable (sp70)) :=
  propLogic18 _ _ fact72 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact74 : ¬(Countable (sp22)) :=
  propLogic35 _ _ _ fact73 («conditional_rule.sum-countable» (X := (sp70)) (Y := (sp53)))
private theorem fact75 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact76 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact77 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic39 _ _ _ fact75 fact76 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact78 : ¬(FirstCountableTopology (sp70)) :=
  propLogic124 _ _ _ Shared03.fact608 fact77 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact79 : ¬(FirstCountableTopology (sp22)) :=
  propLogic35 _ _ _ fact78 («conditional_rule.sum-first-countable» (X := (sp70)) (Y := (sp53)))
private theorem fact80 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact71 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact81 : ¬(SecondCountableTopology (sp70)) :=
  propLogic19 _ _ fact80 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact82 : ¬(SecondCountableTopology (sp22)) :=
  propLogic35 _ _ _ fact81 («conditional_rule.sum-second-countable» (X := (sp70)) (Y := (sp53)))
private theorem fact83 : ¬(BaireSpace (sp53)) :=
  have _h165 : Nonempty (sp71) := condition24
  have _h166 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic73 _ _ _ _ _ _ _ Shared03.fact663 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact84 : ¬(BaireSpace (sp22)) :=
  propLogic29 _ _ _ fact83 («conditional_rule.sum-baire» (X := (sp70)) (Y := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h172 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h172
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h171 : Nonempty (sp71) := condition24
  have _h173 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic79 _ _ _ Shared03.fact641 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact87 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic43 _ _ _ fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact88 : ¬(T2Space (sp45)) :=
  have _h178 : Nonempty (sp71) := condition24
  have _h179 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic29 _ _ _ Shared03.fact649 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact89 : ¬(T2Space (sp18)) :=
  propLogic43 _ _ _ fact88 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact90 : LocallyCompactSpace (sp45) :=
  propLogic77 _ _ _ Shared03.fact1141 Shared03.fact134 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact91 : LocallyCompactSpace (sp18) :=
  propLogic45 _ _ _ Shared03.fact854 fact90 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact92 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h188 : Nonempty (sp71) := condition24
  have _h189 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic29 _ _ _ Shared03.fact652 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact93 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic43 _ _ _ fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact94 : ¬(BaireSpace (sp45)) :=
  have _h194 : Nonempty (sp71) := condition24
  have _h195 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic96 _ _ _ _ _ _ _ Shared03.fact613 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact95 : ¬(BaireSpace (sp18)) :=
  propLogic43 _ _ _ fact94 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact96 : TopologyByExample.TDSpace (sp45) :=
  propLogic77 _ _ _ Shared03.fact1151 Shared03.fact643 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact97 : T1Space (sp45) :=
  propLogic77 _ _ _ Shared03.fact1150 Shared03.fact201 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact98 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact99 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact100 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact101 : TopologyByExample.TDSpace (sp65) :=
  propLogic64 _ _ _ Shared00.fact49 fact100 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact102 : T1Space (sp65) :=
  propLogic64 _ _ _ Shared00.fact48 fact99 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact103 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact104 : TopologyByExample.KCSpace (sp65) :=
  propLogic64 _ _ _ Shared00.fact34 fact103 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact105 : T2Space (sp65) :=
  propLogic64 _ _ _ Shared00.fact33 fact98 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact106 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact107 : TopologyByExample.DSpace (sp65) :=
  propLogic64 _ _ _ Shared00.fact45 fact106 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact108 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact109 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic64 _ _ _ Shared00.fact44 fact108 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact110 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact111 : TopologyByExample.SoberSpace (sp65) :=
  propLogic64 _ _ _ Shared00.fact42 fact110 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact112 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic28 _ _ _ Shared00.fact23 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact113 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic28 _ _ _ Shared00.fact50 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact114 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic28 _ _ _ Shared00.fact27 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact115 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic28 _ _ _ Shared00.fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact116 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic28 _ _ _ Shared00.fact43 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact117 : ¬(CompactSpace (sp65)) :=
  propLogic28 _ _ _ Shared00.fact39 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact118 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic28 _ _ _ Shared00.fact40 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact119 : ¬(PrespectralSpace (sp65)) :=
  propLogic28 _ _ _ Shared00.fact41 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact120 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact121 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic64 _ _ _ Shared00.fact35 fact120 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact122 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic28 _ _ _ Shared00.fact47 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact123 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact124 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact125 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact124 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact126 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact125 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact127 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic38 _ _ _ fact126 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact128 : ¬(Finite (sp65)) :=
  propLogic28 _ _ _ Shared00.fact46 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact129 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact130 : Countable (sp65) :=
  propLogic64 _ _ _ Shared00.fact24 fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact131 : ¬(FirstCountableTopology (sp65)) :=
  propLogic28 _ _ _ Shared00.fact22 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact132 : ¬(SecondCountableTopology (sp65)) :=
  propLogic28 _ _ _ Shared00.fact25 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact133 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact134 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic51 _ _ _ _ fact129 fact99 fact133 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition135 : Nonempty TopologyByExample.KirchSpace := by
  have h270 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h270
private theorem fact136 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h271 : Nonempty TopologyByExample.KirchSpace := condition135
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact137 : ¬(BaireSpace (sp65)) :=
  propLogic38 _ _ _ fact136 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact138 : T0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact139 : T0Space (sp65) :=
  propLogic64 _ _ _ Shared00.fact31 fact138 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact140 : TopologyByExample.TDSpace (sp35) :=
  propLogic45 _ _ _ Shared03.fact430 Shared00.fact769 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact141 : ¬(T1Space (sp35)) :=
  propLogic43 _ _ _ Shared00.fact771 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact142 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic43 _ _ _ Shared00.fact762 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact143 : ¬(T2Space (sp35)) :=
  propLogic43 _ _ _ Shared00.fact773 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact144 : TopologyByExample.DSpace (sp35) :=
  propLogic45 _ _ _ Shared03.fact439 Shared00.fact755 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact145 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic43 _ _ _ Shared00.fact774 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact146 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic43 _ _ _ Shared00.fact768 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact147 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic41 _ _ _ Shared03.fact417 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact148 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic41 _ _ _ Shared03.fact443 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact149 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic41 _ _ _ Shared03.fact424 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact150 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic41 _ _ _ Shared03.fact431 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact151 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic45 _ _ _ Shared03.fact435 Shared00.fact753 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact152 : ¬(CompactSpace (sp35)) :=
  propLogic41 _ _ _ Shared03.fact433 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact153 : LocallyCompactSpace (sp35) :=
  propLogic45 _ _ _ Shared03.fact434 Shared00.fact763 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact154 : ¬(PrespectralSpace (sp35)) :=
  propLogic41 _ _ _ Shared03.fact423 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact155 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic43 _ _ _ Shared00.fact751 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact156 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic41 _ _ _ Shared03.fact442 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact157 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic41 _ _ _ Shared03.fact422 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact158 : ¬(Finite (sp35)) :=
  propLogic41 _ _ _ Shared03.fact440 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact159 : ¬(Countable (sp35)) :=
  propLogic41 _ _ _ Shared03.fact438 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact160 : FirstCountableTopology (sp35) :=
  propLogic45 _ _ _ Shared03.fact441 Shared00.fact760 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact161 : ¬(SecondCountableTopology (sp35)) :=
  propLogic41 _ _ _ Shared03.fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact162 : ¬(BaireSpace (sp35)) :=
  propLogic43 _ _ _ Shared00.fact749 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact163 : T0Space (sp35) :=
  propLogic45 _ _ _ Shared03.fact446 Shared00.fact770 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact164 : TopologyByExample.TDSpace (sp40) :=
  propLogic45 _ _ _ Shared03.fact430 Shared02.fact654 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact165 : T1Space (sp40) :=
  propLogic45 _ _ _ Shared03.fact413 Shared00.fact735 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact166 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic43 _ _ _ Shared00.fact721 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact167 : ¬(T2Space (sp40)) :=
  propLogic43 _ _ _ Shared00.fact737 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact168 : TopologyByExample.DSpace (sp40) :=
  propLogic45 _ _ _ Shared03.fact439 Shared02.fact638 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact169 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic43 _ _ _ Shared02.fact660 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact170 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic43 _ _ _ Shared02.fact652 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact171 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic41 _ _ _ Shared03.fact417 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact172 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic41 _ _ _ Shared03.fact443 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact173 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic41 _ _ _ Shared03.fact424 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact174 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic41 _ _ _ Shared03.fact431 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact175 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic45 _ _ _ Shared03.fact435 Shared00.fact708 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact176 : ¬(CompactSpace (sp40)) :=
  propLogic41 _ _ _ Shared03.fact433 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact177 : LocallyCompactSpace (sp40) :=
  propLogic45 _ _ _ Shared03.fact434 Shared00.fact722 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact178 : ¬(PrespectralSpace (sp40)) :=
  propLogic41 _ _ _ Shared03.fact423 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact179 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic43 _ _ _ Shared02.fact634 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact180 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic41 _ _ _ Shared03.fact442 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact181 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic41 _ _ _ Shared03.fact422 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact182 : ¬(Finite (sp40)) :=
  propLogic41 _ _ _ Shared03.fact440 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact183 : ¬(Countable (sp40)) :=
  propLogic41 _ _ _ Shared03.fact438 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact184 : FirstCountableTopology (sp40) :=
  propLogic45 _ _ _ Shared03.fact441 Shared02.fact642 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact185 : ¬(SecondCountableTopology (sp40)) :=
  propLogic41 _ _ _ Shared03.fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact186 : ¬(BaireSpace (sp40)) :=
  propLogic43 _ _ _ Shared02.fact630 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact187 : T0Space (sp40) :=
  propLogic45 _ _ _ Shared03.fact446 Shared02.fact656 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact188 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic43 _ _ _ Shared02.fact700 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact189 : ¬(T1Space (sp44)) :=
  propLogic43 _ _ _ Shared02.fact887 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact190 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic43 _ _ _ Shared02.fact884 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact191 : ¬(T2Space (sp44)) :=
  propLogic43 _ _ _ Shared02.fact888 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact192 : TopologyByExample.DSpace (sp44) :=
  propLogic45 _ _ _ Shared03.fact439 Shared02.fact680 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact193 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic43 _ _ _ Shared02.fact706 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact194 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic43 _ _ _ Shared02.fact697 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact195 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic41 _ _ _ Shared03.fact417 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact196 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic41 _ _ _ Shared03.fact443 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact197 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic41 _ _ _ Shared03.fact424 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact198 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic41 _ _ _ Shared03.fact431 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact199 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic45 _ _ _ Shared03.fact435 Shared02.fact881 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact200 : ¬(CompactSpace (sp44)) :=
  propLogic41 _ _ _ Shared03.fact433 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact201 : LocallyCompactSpace (sp44) :=
  propLogic45 _ _ _ Shared03.fact434 Shared02.fact885 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact202 : ¬(PrespectralSpace (sp44)) :=
  propLogic41 _ _ _ Shared03.fact423 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact203 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic45 _ _ _ Shared03.fact432 Shared02.fact670 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact204 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic41 _ _ _ Shared03.fact442 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact205 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic41 _ _ _ Shared03.fact422 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact206 : ¬(Finite (sp44)) :=
  propLogic41 _ _ _ Shared03.fact440 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact207 : ¬(Countable (sp44)) :=
  propLogic41 _ _ _ Shared03.fact438 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact208 : FirstCountableTopology (sp44) :=
  propLogic45 _ _ _ Shared03.fact441 Shared02.fact685 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact209 : ¬(SecondCountableTopology (sp44)) :=
  propLogic41 _ _ _ Shared03.fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact210 : ¬(BaireSpace (sp44)) :=
  propLogic43 _ _ _ Shared02.fact877 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact211 : T0Space (sp44) :=
  propLogic45 _ _ _ Shared03.fact446 Shared02.fact703 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact212 : TopologyByExample.TDSpace (sp49) :=
  propLogic64 _ _ _ Shared03.fact430 Shared02.fact546 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact213 : ¬(T1Space (sp49)) :=
  propLogic38 _ _ _ Shared02.fact548 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact214 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic38 _ _ _ Shared02.fact541 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact215 : ¬(T2Space (sp49)) :=
  propLogic38 _ _ _ Shared02.fact549 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact216 : TopologyByExample.DSpace (sp49) :=
  propLogic64 _ _ _ Shared03.fact439 Shared02.fact538 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact217 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic38 _ _ _ Shared02.fact550 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact218 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic38 _ _ _ Shared02.fact545 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact219 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic28 _ _ _ Shared03.fact417 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact220 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact443 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact221 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact424 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact222 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact431 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact223 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic64 _ _ _ Shared03.fact435 Shared02.fact536 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact224 : ¬(CompactSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact433 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact225 : LocallyCompactSpace (sp49) :=
  propLogic64 _ _ _ Shared03.fact434 Shared02.fact542 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact226 : ¬(PrespectralSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact423 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact227 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic64 _ _ _ Shared03.fact432 Shared02.fact534 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact228 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact442 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact229 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact422 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact230 : ¬(Finite (sp49)) :=
  propLogic28 _ _ _ Shared03.fact440 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact231 : ¬(Countable (sp49)) :=
  propLogic28 _ _ _ Shared03.fact438 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact232 : FirstCountableTopology (sp49) :=
  propLogic64 _ _ _ Shared03.fact441 Shared02.fact540 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact233 : ¬(SecondCountableTopology (sp49)) :=
  propLogic28 _ _ _ Shared03.fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact234 : ¬(BaireSpace (sp49)) :=
  propLogic38 _ _ _ Shared02.fact532 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact235 : T0Space (sp49) :=
  propLogic64 _ _ _ Shared03.fact446 Shared02.fact547 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact236 : TopologyByExample.TDSpace (sp69) :=
  propLogic32 _ _ _ Shared03.fact430 Shared03.fact833 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact237 : T1Space (sp69) :=
  propLogic32 _ _ _ Shared03.fact413 Shared03.fact804 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact238 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic29 _ _ _ Shared03.fact870 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact239 : ¬(T2Space (sp69)) :=
  propLogic29 _ _ _ Shared03.fact882 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact240 : TopologyByExample.DSpace (sp69) :=
  propLogic32 _ _ _ Shared03.fact439 Shared03.fact805 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact241 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic29 _ _ _ Shared03.fact806 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact242 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic29 _ _ _ Shared03.fact807 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact243 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic29 _ _ _ Shared03.fact801 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact244 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic29 _ _ _ Shared03.fact834 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact245 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic29 _ _ _ Shared03.fact809 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact246 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic29 _ _ _ Shared03.fact808 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact247 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic32 _ _ _ Shared03.fact435 Shared03.fact825 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact248 : ¬(CompactSpace (sp69)) :=
  propLogic35 _ _ _ Shared03.fact433 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact249 : LocallyCompactSpace (sp69) :=
  propLogic32 _ _ _ Shared03.fact434 Shared03.fact824 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact250 : ¬(PrespectralSpace (sp69)) :=
  propLogic35 _ _ _ Shared03.fact423 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact251 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic32 _ _ _ Shared03.fact432 Shared02.fact327 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact252 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic35 _ _ _ Shared03.fact442 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact253 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic29 _ _ _ Shared03.fact886 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact254 : ¬(Finite (sp69)) :=
  propLogic29 _ _ _ Shared03.fact866 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact255 : ¬(Countable (sp69)) :=
  propLogic35 _ _ _ Shared03.fact438 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact256 : FirstCountableTopology (sp69) :=
  propLogic32 _ _ _ Shared03.fact441 Shared03.fact830 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact257 : ¬(SecondCountableTopology (sp69)) :=
  propLogic35 _ _ _ Shared03.fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact258 : ¬(BaireSpace (sp69)) :=
  propLogic29 _ _ _ Shared03.fact814 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact259 : T0Space (sp69) :=
  propLogic32 _ _ _ Shared03.fact446 Shared03.fact839 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact260 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic31 _ _ Shared02.fact1271 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition261 : Nonempty TopologyByExample.LongRay := by
  have h522 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition262 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := by
  have h523 : Nonempty TopologyByExample.LongRay := condition261
  let : Nonempty TopologyByExample.LongRay := h523
  have h521 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := inferInstance
  exact h521
private theorem fact263 : ¬(T1Space (sp38)) :=
  have _h524 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition262
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact264 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h527 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition262
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact265 : ¬(T2Space (sp38)) :=
  have _h530 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition262
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact266 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic31 _ _ Shared02.fact1257 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact267 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic31 _ _ Shared02.fact1274 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact268 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic31 _ _ Shared02.fact1269 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact269 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic31 _ _ Shared02.fact1226 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact270 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic31 _ _ Shared02.fact1266 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact271 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic31 _ _ Shared02.fact1234 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact272 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic31 _ _ Shared02.fact1239 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact273 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic33 _ _ Shared02.fact1252 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact274 : CompactSpace (sp38) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact275 : LocallyCompactSpace (sp38) :=
  propLogic33 _ _ Shared02.fact1262 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact276 : ¬(PrespectralSpace (sp38)) :=
  propLogic31 _ _ Shared02.fact1244 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact277 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic33 _ _ Shared02.fact1241 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact278 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic31 _ _ Shared02.fact1264 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact279 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h559 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition262
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact280 : ¬(Finite (sp38)) :=
  propLogic31 _ _ Shared02.fact1259 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact281 : ¬(Countable (sp38)) :=
  propLogic31 _ _ Shared02.fact1256 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact282 : FirstCountableTopology (sp38) :=
  propLogic33 _ _ Shared02.fact1261 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact283 : ¬(SecondCountableTopology (sp38)) :=
  propLogic31 _ _ Shared02.fact1268 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact284 : ¬(BaireSpace (sp38)) :=
  propLogic31 _ _ Shared02.fact1236 («conditional_rule.open-extension-baire» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact285 : T0Space (sp38) :=
  propLogic33 _ _ Shared02.fact1273 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact286 : TopologyByExample.TDSpace (sp50) :=
  propLogic33 _ _ fact236 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition287 : Nonempty (sp69) := by
  have h577 : Nonempty TopologyByExample.LongRay := condition261
  let : Nonempty TopologyByExample.LongRay := h577
  have h576 : Nonempty (sp69) := inferInstance
  exact h576
private theorem fact288 : ¬(T1Space (sp50)) :=
  have _h578 : Nonempty (sp69) := condition287
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact289 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h581 : Nonempty (sp69) := condition287
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact290 : ¬(T2Space (sp50)) :=
  have _h584 : Nonempty (sp69) := condition287
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact291 : TopologyByExample.DSpace (sp50) :=
  propLogic33 _ _ fact240 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact292 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic31 _ _ fact241 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact293 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic31 _ _ fact242 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact294 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic31 _ _ fact243 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact295 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic31 _ _ fact244 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact296 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic31 _ _ fact245 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact297 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic31 _ _ fact246 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact298 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic33 _ _ fact247 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact299 : CompactSpace (sp50) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact300 : LocallyCompactSpace (sp50) :=
  propLogic33 _ _ fact249 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact301 : ¬(PrespectralSpace (sp50)) :=
  propLogic31 _ _ fact250 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact302 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic33 _ _ fact251 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact303 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic31 _ _ fact252 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact304 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h613 : Nonempty (sp69) := condition287
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact305 : ¬(Finite (sp50)) :=
  propLogic31 _ _ fact254 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact306 : ¬(Countable (sp50)) :=
  propLogic31 _ _ fact255 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact307 : FirstCountableTopology (sp50) :=
  propLogic33 _ _ fact256 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact308 : ¬(SecondCountableTopology (sp50)) :=
  propLogic31 _ _ fact257 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact309 : ¬(BaireSpace (sp50)) :=
  propLogic31 _ _ fact258 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact310 : T0Space (sp50) :=
  propLogic33 _ _ fact259 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact311 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h628 : Nonempty (sp71) := condition24
  have _h629 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic28 _ _ _ Shared02.fact422 («conditional_rule.product-alexandrov» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact312 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h632 : Nonempty (sp71) := condition24
  have _h633 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic47 _ _ _ _ _ Shared02.fact429 («conditional_rule.product-scott-transfers» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact313 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h636 : Nonempty (sp71) := condition24
  have _h637 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic28 _ _ _ Shared02.fact421 («conditional_rule.product-b-space» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact314 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h640 : Nonempty (sp71) := condition24
  have _h641 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic28 _ _ _ Shared02.fact426 («conditional_rule.product-c-space» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact315 : ¬(PrespectralSpace (sp53)) :=
  have _h644 : Nonempty (sp71) := condition24
  have _h645 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic28 _ _ _ Shared02.fact217 («conditional_rule.product-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact316 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h648 : Nonempty (sp71) := condition24
  have _h649 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic28 _ _ _ Shared02.fact255 («conditional_rule.product-noetherian» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact317 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h652 : Nonempty (sp71) := condition24
  have _h653 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic28 _ _ _ Shared02.fact433 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact318 : ¬(Finite (sp53)) :=
  have _h656 : Nonempty (sp71) := condition24
  have _h657 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic28 _ _ _ Shared02.fact427 («conditional_rule.product-finite» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact319 : ¬(Countable (sp53)) :=
  have _h660 : Nonempty (sp71) := condition24
  have _h661 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic28 _ _ _ Shared02.fact233 («conditional_rule.product-countable» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact320 : FirstCountableTopology (sp71) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact321 : FirstCountableTopology (sp53) :=
  propLogic13 _ _ _ fact320 Shared03.fact683 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact322 : SecondCountableTopology (sp71) :=
  have h668 : Finite Bool := inferInstance
  let : Finite Bool := h668
  have h669 : Countable Bool := (by
    let I := Bool
    let h_finite := h668
    exact (inferInstance))
  let : Countable Bool := h669
  (by
    let I := Bool
    let h_finite := h668
    let h_countable := h669
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact323 : SecondCountableTopology (sp53) :=
  propLogic13 _ _ _ fact322 Shared03.fact692 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact324 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic43 _ _ _ Shared02.fact700 («conditional_rule.sum-t-d» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact325 : ¬(T1Space (sp30)) :=
  propLogic43 _ _ _ Shared02.fact887 («conditional_rule.sum-t1» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact326 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic41 _ _ _ Shared02.fact428 («conditional_rule.sum-kc-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact327 : ¬(T2Space (sp30)) :=
  propLogic41 _ _ _ Shared02.fact431 («conditional_rule.sum-t2» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact328 : TopologyByExample.DSpace (sp30) :=
  propLogic45 _ _ _ Shared02.fact242 Shared02.fact680 («conditional_rule.sum-d-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact329 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic43 _ _ _ Shared02.fact706 («conditional_rule.sum-well-filtered» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact330 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic43 _ _ _ Shared02.fact697 («conditional_rule.sum-sober» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact331 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic41 _ _ _ Shared02.fact422 («conditional_rule.sum-alexandrov» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact332 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic41 _ _ _ Shared02.fact429 («conditional_rule.sum-scott» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact333 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic41 _ _ _ Shared02.fact421 («conditional_rule.sum-b-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact334 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic41 _ _ _ Shared02.fact426 («conditional_rule.sum-c-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact335 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic45 _ _ _ Shared03.fact1142 Shared02.fact881 («conditional_rule.sum-core-compact» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact336 : ¬(CompactSpace (sp30)) :=
  propLogic41 _ _ _ Shared02.fact213 («conditional_rule.sum-compact» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact337 : LocallyCompactSpace (sp30) :=
  propLogic45 _ _ _ Shared03.fact1141 Shared02.fact885 («conditional_rule.sum-locally-compact» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact338 : ¬(PrespectralSpace (sp30)) :=
  propLogic41 _ _ _ Shared02.fact217 («conditional_rule.sum-compact-open-basis» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact339 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic41 _ _ _ Shared02.fact207 («conditional_rule.sum-coherent» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact340 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic41 _ _ _ Shared02.fact255 («conditional_rule.sum-noetherian» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact341 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic41 _ _ _ Shared02.fact433 («conditional_rule.sum-zero-dimensional» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact342 : ¬(Finite (sp30)) :=
  propLogic41 _ _ _ Shared02.fact427 («conditional_rule.sum-finite» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact343 : ¬(Countable (sp30)) :=
  propLogic41 _ _ _ Shared02.fact233 («conditional_rule.sum-countable» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact344 : FirstCountableTopology (sp30) :=
  propLogic45 _ _ _ fact320 Shared02.fact685 («conditional_rule.sum-first-countable» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact345 : SecondCountableTopology (sp30) :=
  propLogic45 _ _ _ fact322 Shared02.fact694 («conditional_rule.sum-second-countable» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact346 : ¬(BaireSpace (sp30)) :=
  propLogic43 _ _ _ Shared02.fact877 («conditional_rule.sum-baire» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact347 : T0Space (sp30) :=
  propLogic45 _ _ _ Shared03.fact1155 Shared02.fact703 («conditional_rule.sum-t0» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact348 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic41 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact349 : ¬(T1Space (sp5)) :=
  propLogic41 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact350 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic41 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact351 : ¬(T2Space (sp5)) :=
  propLogic41 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact352 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic43 _ _ _ Shared03.fact678 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact353 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic43 _ _ _ fact352 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact354 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic43 _ _ _ Shared03.fact704 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact355 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic43 _ _ _ fact354 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact356 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic43 _ _ _ Shared03.fact696 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact357 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic43 _ _ _ fact356 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact358 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic41 _ _ _ Shared03.fact92 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact359 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic43 _ _ _ Shared03.fact691 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact360 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic43 _ _ _ fact359 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact361 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic43 _ _ _ Shared03.fact662 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact362 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic43 _ _ _ fact361 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact363 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic43 _ _ _ Shared03.fact665 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact364 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic43 _ _ _ fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact365 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic45 _ _ _ Shared03.fact128 Shared03.fact675 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact366 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic45 _ _ _ Shared03.fact125 fact365 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact367 : ¬(CompactSpace (sp25)) :=
  propLogic41 _ _ _ Shared03.fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact368 : ¬(CompactSpace (sp5)) :=
  propLogic43 _ _ _ fact367 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact369 : LocallyCompactSpace (sp25) :=
  propLogic45 _ _ _ Shared03.fact127 Shared03.fact687 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact370 : LocallyCompactSpace (sp5) :=
  propLogic45 _ _ _ Shared03.fact124 fact369 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact371 : PrespectralSpace (sp25) :=
  propLogic45 _ _ _ Shared03.fact934 Shared03.fact672 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact372 : PrespectralSpace (sp5) :=
  propLogic45 _ _ _ Shared03.fact623 fact371 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact373 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic43 _ _ _ Shared03.fact667 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact374 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic43 _ _ _ fact373 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact375 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic41 _ _ _ Shared03.fact174 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact376 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic43 _ _ _ fact375 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact377 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic41 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact378 : ¬(Finite (sp5)) :=
  propLogic41 _ _ _ Shared03.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact379 : ¬(Countable (sp25)) :=
  propLogic43 _ _ _ Shared03.fact677 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact380 : ¬(Countable (sp5)) :=
  propLogic43 _ _ _ fact379 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact381 : FirstCountableTopology (sp25) :=
  propLogic45 _ _ _ Shared03.fact940 Shared03.fact684 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact382 : FirstCountableTopology (sp5) :=
  propLogic45 _ _ _ Shared03.fact1045 fact381 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact383 : SecondCountableTopology (sp25) :=
  propLogic45 _ _ _ Shared03.fact949 Shared03.fact693 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact384 : SecondCountableTopology (sp5) :=
  propLogic45 _ _ _ Shared03.fact1044 fact383 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact385 : ¬(BaireSpace (sp25)) :=
  propLogic43 _ _ _ Shared03.fact664 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact386 : ¬(BaireSpace (sp5)) :=
  propLogic43 _ _ _ fact385 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact387 : T0Space (sp25) :=
  propLogic45 _ _ _ Shared03.fact198 Shared03.fact700 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact388 : T0Space (sp5) :=
  propLogic45 _ _ _ Shared03.fact90 fact387 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact389 : TopologyByExample.TDSpace (sp25) :=
  propLogic45 _ _ _ Shared03.fact954 Shared03.fact698 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact390 : ¬(T1Space (sp25)) :=
  propLogic41 _ _ _ Shared03.fact959 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact391 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic41 _ _ _ Shared03.fact946 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact392 : ¬(T2Space (sp25)) :=
  propLogic41 _ _ _ Shared03.fact964 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact393 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic43 _ _ _ Shared03.fact659 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact394 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic41 _ _ _ Shared03.fact945 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact395 : ¬(Finite (sp25)) :=
  propLogic41 _ _ _ Shared03.fact938 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact396 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic28 _ _ _ Shared02.fact700 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact397 : ¬(T1Space (sp8)) :=
  propLogic28 _ _ _ Shared02.fact887 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact398 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic28 _ _ _ Shared02.fact884 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact399 : ¬(T2Space (sp8)) :=
  propLogic28 _ _ _ Shared02.fact888 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact400 : TopologyByExample.DSpace (sp52) :=
  propLogic77 _ _ _ Shared03.fact936 Shared02.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact401 : TopologyByExample.DSpace (sp8) :=
  propLogic64 _ _ _ Shared02.fact680 fact400 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact402 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic28 _ _ _ Shared02.fact706 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact403 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic28 _ _ _ Shared02.fact697 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact404 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic28 _ _ _ Shared02.fact875 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact405 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic28 _ _ _ Shared02.fact886 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact406 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic28 _ _ _ Shared02.fact876 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact407 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic28 _ _ _ Shared02.fact878 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact408 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic77 _ _ _ Shared03.fact128 Shared03.fact674 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact409 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic64 _ _ _ Shared02.fact881 fact408 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition410 : Nonempty TopologyByExample.KhalimskyLine := by
  have h845 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h845
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition411 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h847 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h847
private theorem fact412 : ¬(CompactSpace (sp52)) :=
  have _h846 : Nonempty TopologyByExample.KhalimskyLine := condition410
  have _h848 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition411
  propLogic35 _ _ _ Shared03.fact117 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact413 : ¬(CompactSpace (sp8)) :=
  propLogic38 _ _ _ fact412 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact414 : LocallyCompactSpace (sp52) :=
  propLogic77 _ _ _ Shared03.fact127 Shared03.fact673 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact415 : LocallyCompactSpace (sp8) :=
  propLogic64 _ _ _ Shared02.fact885 fact414 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact416 : PrespectralSpace (sp52) :=
  propLogic77 _ _ _ Shared03.fact934 Shared03.fact670 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact417 : PrespectralSpace (sp8) :=
  propLogic64 _ _ _ Shared02.fact880 fact416 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact418 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h861 : Nonempty TopologyByExample.KhalimskyLine := condition410
  have _h862 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition411
  propLogic75 _ _ _ _ _ Shared03.fact666 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact419 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic38 _ _ _ fact418 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact420 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h867 : Nonempty TopologyByExample.KhalimskyLine := condition410
  have _h868 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition411
  propLogic29 _ _ _ Shared03.fact688 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact421 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic38 _ _ _ fact420 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact422 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic28 _ _ _ Shared02.fact889 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact423 : ¬(Finite (sp8)) :=
  propLogic28 _ _ _ Shared02.fact883 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact424 : ¬(Countable (sp52)) :=
  have _h877 : Nonempty TopologyByExample.KhalimskyLine := condition410
  have _h878 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition411
  propLogic29 _ _ _ Shared03.fact676 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact425 : ¬(Countable (sp8)) :=
  propLogic38 _ _ _ fact424 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact426 : FirstCountableTopology (sp52) :=
  propLogic77 _ _ _ Shared03.fact940 Shared03.fact682 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact427 : FirstCountableTopology (sp8) :=
  propLogic64 _ _ _ Shared02.fact685 fact426 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact428 : SecondCountableTopology (sp52) :=
  propLogic77 _ _ _ Shared03.fact949 Shared03.fact681 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact429 : SecondCountableTopology (sp8) :=
  propLogic64 _ _ _ Shared02.fact694 fact428 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact430 : ¬(BaireSpace (sp8)) :=
  propLogic28 _ _ _ Shared02.fact877 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact431 : T0Space (sp52) :=
  propLogic77 _ _ _ Shared03.fact198 Shared03.fact699 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact432 : T0Space (sp8) :=
  propLogic64 _ _ _ Shared02.fact703 fact431 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact433 : TopologyByExample.TDSpace (sp33) :=
  propLogic45 _ _ _ Shared03.fact954 Shared02.fact654 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact434 : ¬(T1Space (sp33)) :=
  propLogic41 _ _ _ Shared03.fact959 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact435 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic41 _ _ _ Shared03.fact946 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact436 : ¬(T2Space (sp33)) :=
  propLogic41 _ _ _ Shared03.fact964 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact437 : TopologyByExample.DSpace (sp33) :=
  propLogic45 _ _ _ Shared03.fact936 Shared02.fact638 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact438 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact660 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact439 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact652 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact440 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic43 _ _ _ Shared02.fact626 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact441 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact648 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact442 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact628 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact443 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact632 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact444 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic45 _ _ _ Shared03.fact128 Shared00.fact708 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact445 : ¬(CompactSpace (sp33)) :=
  propLogic41 _ _ _ Shared03.fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact446 : LocallyCompactSpace (sp33) :=
  propLogic45 _ _ _ Shared03.fact127 Shared00.fact722 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact447 : PrespectralSpace (sp33) :=
  propLogic45 _ _ _ Shared03.fact934 Shared00.fact705 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact448 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact634 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact449 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic41 _ _ _ Shared03.fact174 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact450 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic41 _ _ _ Shared03.fact945 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact451 : ¬(Finite (sp33)) :=
  propLogic41 _ _ _ Shared03.fact938 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact452 : ¬(Countable (sp33)) :=
  propLogic43 _ _ _ Shared02.fact636 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact453 : FirstCountableTopology (sp33) :=
  propLogic45 _ _ _ Shared03.fact940 Shared02.fact642 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact454 : SecondCountableTopology (sp33) :=
  propLogic45 _ _ _ Shared03.fact949 Shared02.fact650 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact455 : ¬(BaireSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact630 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact456 : T0Space (sp33) :=
  propLogic45 _ _ _ Shared03.fact198 Shared02.fact656 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact457 : TopologyByExample.TDSpace (sp63) :=
  propLogic64 _ _ _ Shared02.fact416 Shared03.fact644 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact458 : ¬(T1Space (sp63)) :=
  propLogic38 _ _ _ Shared03.fact646 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact459 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic38 _ _ _ Shared02.fact1035 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact460 : ¬(T2Space (sp63)) :=
  propLogic38 _ _ _ Shared02.fact1051 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact461 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic38 _ _ _ Shared03.fact153 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact462 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic38 _ _ _ Shared03.fact694 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact463 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic38 _ _ _ Shared03.fact695 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact464 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic28 _ _ _ Shared02.fact389 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact465 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic28 _ _ _ Shared02.fact417 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact466 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic28 _ _ _ Shared02.fact395 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact467 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic28 _ _ _ Shared02.fact394 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact468 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic28 _ _ _ Shared02.fact406 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact469 : ¬(CompactSpace (sp63)) :=
  propLogic28 _ _ _ Shared02.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact470 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic28 _ _ _ Shared02.fact393 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact471 : ¬(PrespectralSpace (sp63)) :=
  propLogic28 _ _ _ Shared02.fact402 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact472 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic64 _ _ _ Shared02.fact398 Shared01.fact1240 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact473 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic28 _ _ _ Shared02.fact415 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact474 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic28 _ _ _ Shared02.fact420 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact475 : ¬(Finite (sp63)) :=
  propLogic28 _ _ _ Shared02.fact412 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact476 : ¬(Countable (sp63)) :=
  propLogic28 _ _ _ Shared02.fact409 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact477 : FirstCountableTopology (sp63) :=
  propLogic64 _ _ _ Shared02.fact414 Shared03.fact683 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact478 : SecondCountableTopology (sp63) :=
  propLogic64 _ _ _ Shared02.fact413 Shared03.fact692 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact479 : ¬(BaireSpace (sp63)) :=
  propLogic38 _ _ _ Shared03.fact663 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact480 : T0Space (sp63) :=
  propLogic64 _ _ _ Shared02.fact418 Shared03.fact203 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact481 : ¬(T1Space (sp42)) :=
  propLogic43 _ _ _ Shared02.fact887 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact482 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic43 _ _ _ Shared02.fact884 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact483 : ¬(T2Space (sp42)) :=
  propLogic43 _ _ _ Shared02.fact888 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact484 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic41 _ _ _ Shared02.fact420 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact485 : ¬(BaireSpace (sp42)) :=
  propLogic43 _ _ _ Shared02.fact877 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact486 : TopologyByExample.TDSpace (sp37) :=
  propLogic33 _ _ fact457 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition487 : Nonempty (sp63) := by
  have h1005 : Nonempty TopologyByExample.NatUpperSpace := condition25
  let : Nonempty TopologyByExample.NatUpperSpace := h1005
  have h1004 : Nonempty (sp63) := inferInstance
  exact h1004
private theorem fact488 : ¬(T1Space (sp37)) :=
  have _h1006 : Nonempty (sp63) := condition487
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact489 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h1009 : Nonempty (sp63) := condition487
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact490 : ¬(T2Space (sp37)) :=
  have _h1012 : Nonempty (sp63) := condition487
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact491 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic31 _ _ fact461 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact492 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic31 _ _ fact462 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact493 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic31 _ _ fact463 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact494 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic31 _ _ fact464 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact495 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic31 _ _ fact465 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact496 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic31 _ _ fact466 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact497 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic31 _ _ fact467 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact498 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic31 _ _ fact468 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact499 : CompactSpace (sp37) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact500 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic31 _ _ fact470 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact501 : ¬(PrespectralSpace (sp37)) :=
  propLogic31 _ _ fact471 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact502 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic33 _ _ fact472 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact503 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic31 _ _ fact473 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact504 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h1041 : Nonempty (sp63) := condition487
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact505 : ¬(Finite (sp37)) :=
  propLogic31 _ _ fact475 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact506 : ¬(Countable (sp37)) :=
  propLogic31 _ _ fact476 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact507 : FirstCountableTopology (sp37) :=
  propLogic33 _ _ fact477 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact508 : SecondCountableTopology (sp37) :=
  propLogic33 _ _ fact478 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact509 : ¬(BaireSpace (sp37)) :=
  propLogic31 _ _ fact479 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact510 : T0Space (sp37) :=
  propLogic33 _ _ fact480 («conditional_rule.open-extension-t0» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition511 : Nonempty (CofiniteTopology ℕ) := by
  have h1059 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1059
  have h1058 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1059
    exact (inferInstance))
  exact h1058
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition512 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1061 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1061
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition513 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h1060 : Nonempty (CofiniteTopology ℕ) := condition511
  let : Nonempty (CofiniteTopology ℕ) := h1060
  have h1062 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  let : Nonempty TopologyByExample.NatTopScottSpace := h1062
  have h1057 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h1057
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition514 : Nonempty (sp42) := by
  have h1063 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition513
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1063
  have h1056 : Nonempty (sp42) := inferInstance
  exact h1056
private theorem fact515 : ¬(T1Space (sp20)) :=
  have _h1064 : Nonempty (sp42) := condition514
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact516 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h1067 : Nonempty (sp42) := condition514
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact517 : ¬(T2Space (sp20)) :=
  have _h1070 : Nonempty (sp42) := condition514
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact518 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h1073 : Nonempty (sp42) := condition514
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact519 : ¬(BaireSpace (sp20)) :=
  propLogic31 _ _ fact485 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact520 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact521 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1080 : Nonempty TopologyByExample.KirchSpace := condition135
  propLogic5 _ _ fact133 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact522 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic39 _ _ _ fact520 fact521 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact523 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic2 _ _ _ fact99 fact522 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact524 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic14 _ _ _ fact100 fact523 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact525 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic37 _ _ _ fact98 fact124 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact526 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact525 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact527 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact526 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact528 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact527 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact529 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic4 _ _ _ fact110 fact526 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact530 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact531 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic127 _ _ _ _ fact530 fact98 fact124 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact532 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact531 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact533 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact526 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact534 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact532 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact535 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic128 _ _ _ fact133 fact521 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact536 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic2 _ _ _ fact138 fact535 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact537 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic16 _ _ _ fact129 fact530 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact538 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic41 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact539 : ¬(T1Space (sp13)) :=
  propLogic41 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact540 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic41 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact541 : ¬(T2Space (sp13)) :=
  propLogic41 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact542 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic43 _ _ _ Shared03.fact828 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact543 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic43 _ _ _ fact542 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact544 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic43 _ _ _ Shared03.fact841 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact545 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic43 _ _ _ fact544 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact546 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic43 _ _ _ Shared03.fact837 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact547 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic43 _ _ _ fact546 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact548 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic41 _ _ _ Shared03.fact92 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact549 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic43 _ _ _ Shared03.fact835 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact550 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic43 _ _ _ fact549 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact551 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic43 _ _ _ Shared03.fact810 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact552 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic43 _ _ _ fact551 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact553 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic43 _ _ _ Shared03.fact816 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact554 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic43 _ _ _ fact553 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact555 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic45 _ _ _ Shared03.fact128 Shared03.fact826 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact556 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic45 _ _ _ Shared03.fact125 fact555 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact557 : ¬(CompactSpace (sp41)) :=
  propLogic41 _ _ _ Shared03.fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact558 : ¬(CompactSpace (sp13)) :=
  propLogic43 _ _ _ fact557 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact559 : LocallyCompactSpace (sp41) :=
  propLogic45 _ _ _ Shared03.fact127 Shared03.fact832 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact560 : LocallyCompactSpace (sp13) :=
  propLogic45 _ _ _ Shared03.fact124 fact559 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact561 : PrespectralSpace (sp41) :=
  propLogic45 _ _ _ Shared03.fact934 Shared03.fact823 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact562 : PrespectralSpace (sp13) :=
  propLogic45 _ _ _ Shared03.fact623 fact561 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact563 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic45 _ _ _ Shared03.fact1117 Shared03.fact819 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact564 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic45 _ _ _ Shared03.fact1181 fact563 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact565 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic41 _ _ _ Shared03.fact174 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact566 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic43 _ _ _ fact565 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact567 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic41 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact568 : ¬(Finite (sp13)) :=
  propLogic41 _ _ _ Shared03.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact569 : Countable (sp41) :=
  propLogic45 _ _ _ Shared03.fact144 Shared03.fact827 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact570 : Countable (sp13) :=
  propLogic45 _ _ _ Shared03.fact143 fact569 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact571 : FirstCountableTopology (sp41) :=
  propLogic45 _ _ _ Shared03.fact940 Shared03.fact831 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact572 : FirstCountableTopology (sp13) :=
  propLogic45 _ _ _ Shared03.fact1045 fact571 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact573 : SecondCountableTopology (sp41) :=
  propLogic45 _ _ _ Shared03.fact949 Shared03.fact836 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact574 : SecondCountableTopology (sp13) :=
  propLogic45 _ _ _ Shared03.fact1044 fact573 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact575 : ¬(BaireSpace (sp41)) :=
  propLogic43 _ _ _ Shared03.fact815 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact576 : ¬(BaireSpace (sp13)) :=
  propLogic43 _ _ _ fact575 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact577 : T0Space (sp41) :=
  propLogic45 _ _ _ Shared03.fact198 Shared03.fact840 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact578 : T0Space (sp13) :=
  propLogic45 _ _ _ Shared03.fact90 fact577 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact579 : TopologyByExample.TDSpace (sp41) :=
  propLogic45 _ _ _ Shared03.fact954 Shared03.fact838 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact580 : ¬(T1Space (sp41)) :=
  propLogic41 _ _ _ Shared03.fact959 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact581 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic41 _ _ _ Shared03.fact946 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact582 : ¬(T2Space (sp41)) :=
  propLogic41 _ _ _ Shared03.fact964 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact583 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic43 _ _ _ Shared03.fact803 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact584 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic41 _ _ _ Shared03.fact945 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact585 : ¬(Finite (sp41)) :=
  propLogic41 _ _ _ Shared03.fact938 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact586 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic43 _ _ _ Shared02.fact700 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact587 : ¬(T1Space (sp39)) :=
  propLogic41 _ _ _ Shared03.fact959 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact588 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic41 _ _ _ Shared03.fact946 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact589 : ¬(T2Space (sp39)) :=
  propLogic41 _ _ _ Shared03.fact964 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact590 : TopologyByExample.DSpace (sp39) :=
  propLogic45 _ _ _ Shared03.fact936 Shared02.fact680 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact591 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic43 _ _ _ Shared02.fact706 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact592 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic43 _ _ _ Shared02.fact697 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact593 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic43 _ _ _ Shared02.fact875 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact594 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic43 _ _ _ Shared02.fact886 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact595 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic43 _ _ _ Shared02.fact876 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact596 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic43 _ _ _ Shared02.fact878 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact597 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic45 _ _ _ Shared03.fact128 Shared02.fact881 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact598 : ¬(CompactSpace (sp39)) :=
  propLogic41 _ _ _ Shared03.fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact599 : LocallyCompactSpace (sp39) :=
  propLogic45 _ _ _ Shared03.fact127 Shared02.fact885 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact600 : PrespectralSpace (sp39) :=
  propLogic45 _ _ _ Shared03.fact934 Shared02.fact880 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact601 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic45 _ _ _ Shared03.fact1117 Shared02.fact670 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact602 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic41 _ _ _ Shared03.fact174 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact603 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic41 _ _ _ Shared03.fact945 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact604 : ¬(Finite (sp39)) :=
  propLogic41 _ _ _ Shared03.fact938 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact605 : Countable (sp39) :=
  propLogic45 _ _ _ Shared03.fact144 Shared02.fact882 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact606 : FirstCountableTopology (sp39) :=
  propLogic45 _ _ _ Shared03.fact940 Shared02.fact685 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact607 : SecondCountableTopology (sp39) :=
  propLogic45 _ _ _ Shared03.fact949 Shared02.fact694 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact608 : ¬(BaireSpace (sp39)) :=
  propLogic43 _ _ _ Shared02.fact877 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact609 : T0Space (sp39) :=
  propLogic45 _ _ _ Shared03.fact198 Shared02.fact703 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact610 : TopologyByExample.TDSpace (sp68) :=
  propLogic32 _ _ _ Shared03.fact954 Shared03.fact833 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact611 : ¬(T1Space (sp68)) :=
  propLogic35 _ _ _ Shared03.fact959 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact612 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact870 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact613 : ¬(T2Space (sp68)) :=
  propLogic29 _ _ _ Shared03.fact882 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact614 : TopologyByExample.DSpace (sp68) :=
  propLogic32 _ _ _ Shared03.fact936 Shared03.fact805 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact615 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact806 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact616 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact807 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact617 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic29 _ _ _ Shared03.fact801 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact618 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact834 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact619 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact809 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact620 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact808 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact621 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic32 _ _ _ Shared03.fact128 Shared03.fact825 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact622 : ¬(CompactSpace (sp68)) :=
  propLogic35 _ _ _ Shared03.fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact623 : LocallyCompactSpace (sp68) :=
  propLogic32 _ _ _ Shared03.fact127 Shared03.fact824 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact624 : PrespectralSpace (sp68) :=
  propLogic32 _ _ _ Shared03.fact934 Shared03.fact822 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact625 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic32 _ _ _ Shared03.fact1117 Shared02.fact327 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact626 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic35 _ _ _ Shared03.fact174 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact627 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact886 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact628 : ¬(Finite (sp68)) :=
  propLogic29 _ _ _ Shared03.fact866 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact629 : Countable (sp68) :=
  propLogic32 _ _ _ Shared03.fact144 Shared03.fact811 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact630 : FirstCountableTopology (sp68) :=
  propLogic32 _ _ _ Shared03.fact940 Shared03.fact830 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact631 : SecondCountableTopology (sp68) :=
  propLogic32 _ _ _ Shared03.fact949 Shared03.fact829 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact632 : ¬(BaireSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact814 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact633 : T0Space (sp68) :=
  propLogic32 _ _ _ Shared03.fact198 Shared03.fact839 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact634 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic41 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact635 : ¬(T1Space (sp27)) :=
  propLogic41 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact636 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic41 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact637 : ¬(T2Space (sp27)) :=
  propLogic41 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact638 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic43 _ _ _ Shared01.fact1145 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact639 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic43 _ _ _ Shared01.fact1158 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact640 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic43 _ _ _ Shared01.fact1154 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact641 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic41 _ _ _ Shared03.fact92 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact642 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic45 _ _ _ Shared02.fact456 Shared01.fact1152 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact643 : TopologyByExample.BSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact928 Shared02.fact844 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact644 : TopologyByExample.BSpace (sp27) :=
  propLogic45 _ _ _ Shared03.fact122 fact643 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact645 : TopologyByExample.CSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact932 Shared02.fact849 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact646 : TopologyByExample.CSpace (sp27) :=
  propLogic45 _ _ _ Shared03.fact123 fact645 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact647 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic45 _ _ _ Shared03.fact125 Shared01.fact1144 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact648 : ¬(CompactSpace (sp27)) :=
  propLogic43 _ _ _ Shared01.fact1142 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact649 : LocallyCompactSpace (sp27) :=
  propLogic45 _ _ _ Shared03.fact124 Shared01.fact1149 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact650 : PrespectralSpace (sp27) :=
  propLogic45 _ _ _ Shared03.fact623 Shared01.fact1143 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact651 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact1117 Shared01.fact1240 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact652 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic45 _ _ _ Shared03.fact1181 fact651 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact653 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic43 _ _ _ Shared01.fact1150 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact654 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic41 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact655 : ¬(Finite (sp27)) :=
  propLogic41 _ _ _ Shared03.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact656 : Countable (sp60) :=
  propLogic64 _ _ _ Shared03.fact144 Shared03.fact148 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact657 : Countable (sp27) :=
  propLogic45 _ _ _ Shared03.fact143 fact656 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact658 : FirstCountableTopology (sp27) :=
  propLogic45 _ _ _ Shared03.fact1045 Shared01.fact1147 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact659 : SecondCountableTopology (sp27) :=
  propLogic45 _ _ _ Shared03.fact1044 Shared01.fact1153 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact660 : ¬(BaireSpace (sp27)) :=
  propLogic43 _ _ _ Shared01.fact1141 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact661 : T0Space (sp27) :=
  propLogic45 _ _ _ Shared03.fact90 Shared01.fact1155 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact662 : TopologyByExample.TDSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact954 Shared03.fact644 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact663 : AlexandrovDiscrete (sp60) :=
  propLogic64 _ _ _ Shared03.fact126 Shared03.fact136 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact664 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic31 _ _ fact586 («conditional_rule.open-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition665 : Nonempty (sp39) := by
  have h1366 : Nonempty TopologyByExample.KhalimskyLine := condition410
  let : Nonempty TopologyByExample.KhalimskyLine := h1366
  have h1365 : Nonempty (sp39) := inferInstance
  exact h1365
private theorem fact666 : ¬(T1Space (sp16)) :=
  have _h1367 : Nonempty (sp39) := condition665
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact667 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1370 : Nonempty (sp39) := condition665
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact668 : ¬(T2Space (sp16)) :=
  have _h1373 : Nonempty (sp39) := condition665
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact669 : TopologyByExample.DSpace (sp16) :=
  propLogic33 _ _ fact590 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact670 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic31 _ _ fact591 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact671 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic31 _ _ fact592 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact672 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic31 _ _ fact593 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact673 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic31 _ _ fact594 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact674 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic31 _ _ fact595 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact675 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic31 _ _ fact596 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact676 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic33 _ _ fact597 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact677 : CompactSpace (sp16) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact678 : LocallyCompactSpace (sp16) :=
  propLogic33 _ _ fact599 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact679 : PrespectralSpace (sp16) :=
  propLogic33 _ _ fact600 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact680 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic33 _ _ fact601 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact681 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic31 _ _ fact602 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact682 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1402 : Nonempty (sp39) := condition665
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact683 : ¬(Finite (sp16)) :=
  propLogic31 _ _ fact604 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact684 : Countable (sp16) :=
  propLogic33 _ _ fact605 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact685 : FirstCountableTopology (sp16) :=
  propLogic33 _ _ fact606 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact686 : SecondCountableTopology (sp16) :=
  propLogic33 _ _ fact607 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact687 : ¬(BaireSpace (sp16)) :=
  propLogic31 _ _ fact608 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact688 : T0Space (sp16) :=
  propLogic33 _ _ fact609 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact689 : TopologyByExample.TDSpace (sp46) :=
  propLogic33 _ _ fact610 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition690 : Nonempty (sp68) := by
  have h1420 : Nonempty TopologyByExample.KhalimskyLine := condition410
  let : Nonempty TopologyByExample.KhalimskyLine := h1420
  have h1419 : Nonempty (sp68) := inferInstance
  exact h1419
private theorem fact691 : ¬(T1Space (sp46)) :=
  have _h1421 : Nonempty (sp68) := condition690
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact692 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1424 : Nonempty (sp68) := condition690
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact693 : ¬(T2Space (sp46)) :=
  have _h1427 : Nonempty (sp68) := condition690
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact694 : TopologyByExample.DSpace (sp46) :=
  propLogic33 _ _ fact614 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact695 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic31 _ _ fact615 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact696 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic31 _ _ fact616 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact697 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic31 _ _ fact617 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact698 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic31 _ _ fact618 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact699 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic31 _ _ fact619 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact700 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic31 _ _ fact620 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact701 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic33 _ _ fact621 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact702 : CompactSpace (sp46) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact703 : LocallyCompactSpace (sp46) :=
  propLogic33 _ _ fact623 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact704 : PrespectralSpace (sp46) :=
  propLogic33 _ _ fact624 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact705 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic33 _ _ fact625 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact706 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic31 _ _ fact626 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact707 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1456 : Nonempty (sp68) := condition690
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact708 : ¬(Finite (sp46)) :=
  propLogic31 _ _ fact628 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact709 : Countable (sp46) :=
  propLogic33 _ _ fact629 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact710 : FirstCountableTopology (sp46) :=
  propLogic33 _ _ fact630 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact711 : SecondCountableTopology (sp46) :=
  propLogic33 _ _ fact631 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact712 : ¬(BaireSpace (sp46)) :=
  propLogic31 _ _ fact632 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact713 : T0Space (sp46) :=
  propLogic33 _ _ fact633 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact714 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic31 _ _ fact634 («conditional_rule.open-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition715 : Nonempty (sp27) := by
  have h1474 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  let : Nonempty TopologyByExample.NatTopScottSpace := h1474
  have h1473 : Nonempty (sp27) := inferInstance
  exact h1473
private theorem fact716 : ¬(T1Space (sp7)) :=
  have _h1475 : Nonempty (sp27) := condition715
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact717 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1478 : Nonempty (sp27) := condition715
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact718 : ¬(T2Space (sp7)) :=
  have _h1481 : Nonempty (sp27) := condition715
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact719 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic31 _ _ fact638 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact720 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic31 _ _ fact639 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact721 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic31 _ _ fact640 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact722 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic31 _ _ fact641 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact723 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic33 _ _ fact642 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact724 : TopologyByExample.BSpace (sp7) :=
  propLogic33 _ _ fact644 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact725 : TopologyByExample.CSpace (sp7) :=
  propLogic33 _ _ fact646 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact726 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic33 _ _ fact647 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact727 : CompactSpace (sp7) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact728 : LocallyCompactSpace (sp7) :=
  propLogic33 _ _ fact649 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact729 : PrespectralSpace (sp7) :=
  propLogic33 _ _ fact650 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact730 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic33 _ _ fact652 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact731 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic31 _ _ fact653 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact732 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1510 : Nonempty (sp27) := condition715
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact733 : ¬(Finite (sp7)) :=
  propLogic31 _ _ fact655 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact734 : Countable (sp7) :=
  propLogic33 _ _ fact657 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact735 : FirstCountableTopology (sp7) :=
  propLogic33 _ _ fact658 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact736 : SecondCountableTopology (sp7) :=
  propLogic33 _ _ fact659 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact737 : ¬(BaireSpace (sp7)) :=
  propLogic31 _ _ fact660 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact738 : T0Space (sp7) :=
  propLogic33 _ _ fact661 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact739 : TopologyByExample.TDSpace (sp31) :=
  propLogic33 _ _ fact662 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition740 : Nonempty (sp60) := by
  have h1528 : Nonempty TopologyByExample.KhalimskyLine := condition410
  let : Nonempty TopologyByExample.KhalimskyLine := h1528
  have h1527 : Nonempty (sp60) := inferInstance
  exact h1527
private theorem fact741 : ¬(T1Space (sp31)) :=
  have _h1529 : Nonempty (sp60) := condition740
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact742 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h1532 : Nonempty (sp60) := condition740
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact743 : ¬(T2Space (sp31)) :=
  have _h1535 : Nonempty (sp60) := condition740
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact744 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact1145 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact745 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact1158 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact746 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact1154 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact747 : AlexandrovDiscrete (sp31) :=
  propLogic33 _ _ fact663 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact748 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic33 _ _ Shared01.fact1152 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact749 : TopologyByExample.BSpace (sp31) :=
  propLogic33 _ _ fact643 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact750 : TopologyByExample.CSpace (sp31) :=
  propLogic33 _ _ fact645 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact751 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic33 _ _ Shared01.fact1144 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact752 : CompactSpace (sp31) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact753 : LocallyCompactSpace (sp31) :=
  propLogic33 _ _ Shared01.fact1149 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact754 : PrespectralSpace (sp31) :=
  propLogic33 _ _ Shared01.fact1143 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact755 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic33 _ _ fact651 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact756 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact1150 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact757 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h1564 : Nonempty (sp60) := condition740
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact758 : ¬(Finite (sp31)) :=
  propLogic31 _ _ Shared01.fact1146 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact759 : Countable (sp31) :=
  propLogic33 _ _ fact656 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact760 : FirstCountableTopology (sp31) :=
  propLogic33 _ _ Shared01.fact1147 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact761 : SecondCountableTopology (sp31) :=
  propLogic33 _ _ Shared01.fact1153 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact762 : ¬(BaireSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact1141 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact763 : T0Space (sp31) :=
  propLogic33 _ _ Shared01.fact1155 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact764 : TopologyByExample.TDSpace (sp4) :=
  propLogic33 _ _ Shared03.fact1153 («conditional_rule.closed-extension-t-d» (X := (sp22)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition765 : Nonempty (sp70) := by
  have h1582 : Nonempty (sp70) := inferInstance
  exact h1582
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition766 : Nonempty (sp22) := by
  have h1583 : Nonempty (sp70) := condition765
  let : Nonempty (sp70) := h1583
  have h1581 : Nonempty (sp22) := inferInstance
  exact h1581
private theorem fact767 : ¬(T1Space (sp4)) :=
  have _h1584 : Nonempty (sp22) := condition766
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp22)))
private theorem fact768 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1587 : Nonempty (sp22) := condition766
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp22)))
private theorem fact769 : ¬(T2Space (sp4)) :=
  have _h1590 : Nonempty (sp22) := condition766
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp22)))
private theorem fact770 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic31 _ _ Shared03.fact1147 («conditional_rule.closed-extension-d-space» (X := (sp22)))
private theorem fact771 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic31 _ _ fact31 («conditional_rule.closed-extension-well-filtered» (X := (sp22)))
private theorem fact772 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic31 _ _ fact33 («conditional_rule.closed-extension-sober» (X := (sp22)))
private theorem fact773 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic30 _ _ fact36 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp22)))
private theorem fact774 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic36 _ _ _ fact38 («conditional_rule.closed-extension-scott» (X := (sp22)))
private theorem fact775 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic31 _ _ fact49 («conditional_rule.closed-extension-b-space» (X := (sp22)))
private theorem fact776 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic31 _ _ fact51 («conditional_rule.closed-extension-c-space» (X := (sp22)))
private theorem fact777 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic33 _ _ Shared03.fact1144 («conditional_rule.closed-extension-core-compact» (X := (sp22)))
private theorem fact778 : ¬(CompactSpace (sp4)) :=
  propLogic31 _ _ fact53 («conditional_rule.closed-extension-compact» (X := (sp22)))
private theorem fact779 : LocallyCompactSpace (sp4) :=
  propLogic33 _ _ fact57 («conditional_rule.closed-extension-locally-compact» (X := (sp22)))
private theorem fact780 : ¬(PrespectralSpace (sp4)) :=
  propLogic31 _ _ fact58 («conditional_rule.closed-extension-compact-open-basis» (X := (sp22)))
private theorem fact781 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic31 _ _ fact60 («conditional_rule.closed-extension-coherent» (X := (sp22)))
private theorem fact782 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic31 _ _ fact65 («conditional_rule.closed-extension-noetherian» (X := (sp22)))
private theorem fact783 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1619 : Nonempty (sp22) := condition766
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp22)))
private theorem fact784 : ¬(Finite (sp4)) :=
  propLogic31 _ _ fact69 («conditional_rule.closed-extension-finite» (X := (sp22)))
private theorem fact785 : ¬(Countable (sp4)) :=
  propLogic31 _ _ fact74 («conditional_rule.closed-extension-countable» (X := (sp22)))
private theorem fact786 : ¬(FirstCountableTopology (sp4)) :=
  propLogic31 _ _ fact79 («conditional_rule.closed-extension-first-countable» (X := (sp22)))
private theorem fact787 : ¬(SecondCountableTopology (sp4)) :=
  propLogic31 _ _ fact82 («conditional_rule.closed-extension-second-countable» (X := (sp22)))
private theorem fact788 : BaireSpace (sp4) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp22)))
private theorem fact789 : T0Space (sp4) :=
  propLogic33 _ _ Shared03.fact1157 («conditional_rule.closed-extension-t0» (X := (sp22)))
private theorem fact790 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp18)) :=
  propLogic33 _ _ fact91 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition791 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1637 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1637
private theorem fact792 : ¬(TopologyByExample.TDSpace (sp54)) :=
  have _h1636 : Nonempty (sp71) := condition24
  have _h1638 : Nonempty TopologyByExample.SpecRealSpace := condition791
  propLogic38 _ _ _ Shared03.fact877 («conditional_rule.product-t-d» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact793 : ¬(T1Space (sp54)) :=
  have _h1641 : Nonempty (sp71) := condition24
  have _h1642 : Nonempty TopologyByExample.SpecRealSpace := condition791
  propLogic38 _ _ _ Shared03.fact880 («conditional_rule.product-t1» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact794 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1645 : Nonempty (sp71) := condition24
  have _h1646 : Nonempty TopologyByExample.SpecRealSpace := condition791
  propLogic67 _ _ _ Shared02.fact428 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact795 : ¬(T2Space (sp54)) :=
  have _h1649 : Nonempty (sp71) := condition24
  have _h1650 : Nonempty TopologyByExample.SpecRealSpace := condition791
  propLogic28 _ _ _ Shared02.fact431 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact796 : TopologyByExample.DSpace (sp54) :=
  propLogic13 _ _ _ Shared02.fact242 Shared03.fact862 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact797 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic13 _ _ _ Shared02.fact432 Shared03.fact861 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact798 : TopologyByExample.SoberSpace (sp54) :=
  propLogic13 _ _ _ Shared02.fact430 Shared03.fact860 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact799 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h1659 : Nonempty (sp71) := condition24
  have _h1660 : Nonempty TopologyByExample.SpecRealSpace := condition791
  propLogic28 _ _ _ Shared02.fact422 («conditional_rule.product-alexandrov» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact800 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h1663 : Nonempty (sp71) := condition24
  have _h1664 : Nonempty TopologyByExample.SpecRealSpace := condition791
  propLogic47 _ _ _ _ _ Shared02.fact429 («conditional_rule.product-scott-transfers» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact801 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h1667 : Nonempty (sp71) := condition24
  have _h1668 : Nonempty TopologyByExample.SpecRealSpace := condition791
  propLogic28 _ _ _ Shared02.fact421 («conditional_rule.product-b-space» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact802 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h1671 : Nonempty (sp71) := condition24
  have _h1672 : Nonempty TopologyByExample.SpecRealSpace := condition791
  propLogic28 _ _ _ Shared02.fact426 («conditional_rule.product-c-space» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact803 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic13 _ _ _ Shared03.fact1142 Shared03.fact855 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact804 : ¬(CompactSpace (sp54)) :=
  have _h1677 : Nonempty (sp71) := condition24
  have _h1678 : Nonempty TopologyByExample.SpecRealSpace := condition791
  propLogic28 _ _ _ Shared02.fact213 («conditional_rule.product-compact» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact805 : LocallyCompactSpace (sp54) :=
  propLogic13 _ _ _ Shared03.fact1141 Shared03.fact854 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact806 : ¬(PrespectralSpace (sp54)) :=
  have _h1683 : Nonempty (sp71) := condition24
  have _h1684 : Nonempty TopologyByExample.SpecRealSpace := condition791
  propLogic28 _ _ _ Shared02.fact217 («conditional_rule.product-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact807 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h1687 : Nonempty (sp71) := condition24
  have _h1688 : Nonempty TopologyByExample.SpecRealSpace := condition791
  propLogic80 _ _ _ _ _ Shared02.fact207 («conditional_rule.product-coherent-transfers» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact808 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h1691 : Nonempty (sp71) := condition24
  have _h1692 : Nonempty TopologyByExample.SpecRealSpace := condition791
  propLogic28 _ _ _ Shared02.fact255 («conditional_rule.product-noetherian» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact809 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1695 : Nonempty (sp71) := condition24
  have _h1696 : Nonempty TopologyByExample.SpecRealSpace := condition791
  propLogic28 _ _ _ Shared02.fact433 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact810 : ¬(Finite (sp54)) :=
  have _h1699 : Nonempty (sp71) := condition24
  have _h1700 : Nonempty TopologyByExample.SpecRealSpace := condition791
  propLogic28 _ _ _ Shared02.fact427 («conditional_rule.product-finite» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact811 : ¬(Countable (sp54)) :=
  have _h1703 : Nonempty (sp71) := condition24
  have _h1704 : Nonempty TopologyByExample.SpecRealSpace := condition791
  propLogic28 _ _ _ Shared02.fact233 («conditional_rule.product-countable» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact812 : ¬(FirstCountableTopology (sp54)) :=
  have _h1707 : Nonempty (sp71) := condition24
  propLogic19 _ _ Shared03.fact868 («conditional_rule.product-first-countable-second-factor» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact813 : ¬(SecondCountableTopology (sp54)) :=
  have _h1710 : Nonempty (sp71) := condition24
  propLogic19 _ _ Shared03.fact874 («conditional_rule.product-second-countable-second-factor» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact814 : BaireSpace (sp54) :=
  have _h1713 : Nonempty (sp71) := condition24
  have _h1714 : Nonempty TopologyByExample.SpecRealSpace := condition791
  propLogic65 _ _ _ _ _ _ _ Shared02.fact424 Shared03.fact854 Shared03.fact861 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact815 : T0Space (sp54) :=
  propLogic13 _ _ _ Shared03.fact1155 Shared03.fact859 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact816 : TopologyByExample.TDSpace (sp47) :=
  propLogic13 _ _ _ Shared03.fact1149 Shared03.fact755 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition817 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1722 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1722
private theorem fact818 : ¬(T1Space (sp47)) :=
  have _h1721 : Nonempty (sp70) := condition765
  have _h1723 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic38 _ _ _ Shared00.fact495 («conditional_rule.product-t1» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact819 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1726 : Nonempty (sp70) := condition765
  have _h1727 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic69 _ _ _ Shared00.fact489 («conditional_rule.product-kc-space-factors» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact820 : ¬(T2Space (sp47)) :=
  have _h1730 : Nonempty (sp70) := condition765
  have _h1731 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic38 _ _ _ Shared00.fact496 («conditional_rule.product-t2» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact821 : TopologyByExample.DSpace (sp70) :=
  propLogic0 _ _ Shared03.fact1148 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp70)))
private theorem fact822 : TopologyByExample.DSpace (sp47) :=
  propLogic13 _ _ _ fact821 Shared03.fact713 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact823 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic63 _ _ _ _ _ _ _ _ _ _ Shared03.fact602 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact824 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic13 _ _ _ fact823 Shared03.fact715 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact825 : TopologyByExample.SoberSpace (sp47) :=
  propLogic13 _ _ _ fact54 Shared03.fact714 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact826 : ¬(AlexandrovDiscrete (sp47)) :=
  have _h1744 : Nonempty (sp70) := condition765
  have _h1745 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ fact35 («conditional_rule.product-alexandrov» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact827 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  have _h1748 : Nonempty (sp70) := condition765
  have _h1749 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic47 _ _ _ _ _ fact37 («conditional_rule.product-scott-transfers» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact828 : ¬(TopologyByExample.BSpace (sp47)) :=
  have _h1752 : Nonempty (sp70) := condition765
  have _h1753 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ fact48 («conditional_rule.product-b-space» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact829 : ¬(TopologyByExample.CSpace (sp47)) :=
  have _h1756 : Nonempty (sp70) := condition765
  have _h1757 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ fact50 («conditional_rule.product-c-space» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact830 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic13 _ _ _ Shared03.fact1140 Shared03.fact131 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact831 : CompactSpace (sp70) :=
  propLogic15 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact832 : CompactSpace (sp47) :=
  propLogic13 _ _ _ fact831 Shared03.fact722 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact833 : LocallyCompactSpace (sp47) :=
  propLogic13 _ _ _ fact55 Shared03.fact130 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact834 : ¬(PrespectralSpace (sp47)) :=
  have _h1768 : Nonempty (sp70) := condition765
  have _h1769 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ fact47 («conditional_rule.product-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact835 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  have _h1772 : Nonempty (sp70) := condition765
  have _h1773 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic42 _ _ _ _ _ Shared03.fact108 («conditional_rule.product-coherent-transfers» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact836 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  have _h1776 : Nonempty (sp70) := condition765
  have _h1777 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ fact64 («conditional_rule.product-noetherian» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact837 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1780 : Nonempty (sp70) := condition765
  have _h1781 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ fact46 («conditional_rule.product-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact838 : ¬(Finite (sp47)) :=
  have _h1784 : Nonempty (sp70) := condition765
  have _h1785 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ fact68 («conditional_rule.product-finite» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact839 : ¬(Countable (sp47)) :=
  have _h1788 : Nonempty (sp70) := condition765
  have _h1789 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ fact73 («conditional_rule.product-countable» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact840 : ¬(FirstCountableTopology (sp47)) :=
  have _h1792 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic19 _ _ fact78 («conditional_rule.product-first-countable-first-factor» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact841 : ¬(SecondCountableTopology (sp47)) :=
  have _h1795 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic19 _ _ fact81 («conditional_rule.product-second-countable-first-factor» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact842 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic13 _ _ _ Shared03.fact604 Shared03.fact603 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact843 : BaireSpace (sp70) :=
  propLogic21 _ _ fact842 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact844 : BaireSpace (sp47) :=
  have _h1802 : Nonempty (sp70) := condition765
  have _h1803 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic65 _ _ _ _ _ _ _ fact843 Shared03.fact130 Shared03.fact715 («conditional_rule.product-baire-transfers» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact845 : T0Space (sp47) :=
  propLogic13 _ _ _ Shared03.fact1154 Shared03.fact199 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact846 : TopologyByExample.TDSpace (sp58) :=
  propLogic33 _ _ Shared03.fact1149 («conditional_rule.open-extension-t-d» (X := (sp70)))
private theorem fact847 : ¬(T1Space (sp58)) :=
  have _h1810 : Nonempty (sp70) := condition765
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp70)))
private theorem fact848 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h1813 : Nonempty (sp70) := condition765
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp70)))
private theorem fact849 : ¬(T2Space (sp58)) :=
  have _h1816 : Nonempty (sp70) := condition765
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp70)))
private theorem fact850 : TopologyByExample.DSpace (sp58) :=
  propLogic33 _ _ fact821 («conditional_rule.open-extension-d-space» (X := (sp70)))
private theorem fact851 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic33 _ _ fact823 («conditional_rule.open-extension-well-filtered» (X := (sp70)))
private theorem fact852 : TopologyByExample.SoberSpace (sp58) :=
  propLogic33 _ _ fact54 («conditional_rule.open-extension-sober» (X := (sp70)))
private theorem fact853 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic31 _ _ fact35 («conditional_rule.open-extension-alexandrov» (X := (sp70)))
private theorem fact854 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic31 _ _ fact37 («conditional_rule.open-extension-scott» (X := (sp70)))
private theorem fact855 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic31 _ _ fact48 («conditional_rule.open-extension-b-space» (X := (sp70)))
private theorem fact856 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic31 _ _ fact50 («conditional_rule.open-extension-c-space» (X := (sp70)))
private theorem fact857 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic33 _ _ Shared03.fact1140 («conditional_rule.open-extension-core-compact» (X := (sp70)))
private theorem fact858 : CompactSpace (sp58) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp70)))
private theorem fact859 : LocallyCompactSpace (sp58) :=
  propLogic33 _ _ fact55 («conditional_rule.open-extension-locally-compact» (X := (sp70)))
private theorem fact860 : ¬(PrespectralSpace (sp58)) :=
  propLogic31 _ _ fact47 («conditional_rule.open-extension-compact-open-basis» (X := (sp70)))
private theorem fact861 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic91 _ _ _ _ _ _ _ _ _ _ Shared03.fact602 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact862 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic33 _ _ fact861 («conditional_rule.open-extension-coherent» (X := (sp70)))
private theorem fact863 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic31 _ _ fact64 («conditional_rule.open-extension-noetherian» (X := (sp70)))
private theorem fact864 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h1847 : Nonempty (sp70) := condition765
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact865 : ¬(Finite (sp58)) :=
  propLogic31 _ _ fact68 («conditional_rule.open-extension-finite» (X := (sp70)))
private theorem fact866 : ¬(Countable (sp58)) :=
  propLogic31 _ _ fact73 («conditional_rule.open-extension-countable» (X := (sp70)))
private theorem fact867 : ¬(FirstCountableTopology (sp58)) :=
  propLogic31 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (sp70)))
private theorem fact868 : ¬(SecondCountableTopology (sp58)) :=
  propLogic31 _ _ fact81 («conditional_rule.open-extension-second-countable» (X := (sp70)))
private theorem fact869 : BaireSpace (sp58) :=
  propLogic33 _ _ fact843 («conditional_rule.open-extension-baire» (X := (sp70)))
private theorem fact870 : T0Space (sp58) :=
  propLogic33 _ _ Shared03.fact1154 («conditional_rule.open-extension-t0» (X := (sp70)))
private theorem fact871 : T2Space (sp70) :=
  propLogic117 _ _ _ Shared03.fact602 Shared03.fact603 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact872 : TopologyByExample.TDSpace (sp15) :=
  propLogic33 _ _ fact164 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition873 : Nonempty (sp40) := by
  have h1867 : Nonempty TopologyByExample.LongRay := condition261
  let : Nonempty TopologyByExample.LongRay := h1867
  have h1866 : Nonempty (sp40) := inferInstance
  exact h1866
private theorem fact874 : ¬(T1Space (sp15)) :=
  have _h1868 : Nonempty (sp40) := condition873
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact875 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h1871 : Nonempty (sp40) := condition873
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact876 : ¬(T2Space (sp15)) :=
  have _h1874 : Nonempty (sp40) := condition873
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact877 : TopologyByExample.DSpace (sp15) :=
  propLogic33 _ _ fact168 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact878 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic31 _ _ fact169 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact879 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic31 _ _ fact170 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact880 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic30 _ _ fact171 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact881 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic36 _ _ _ fact172 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact882 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic31 _ _ fact173 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact883 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic31 _ _ fact174 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact884 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic33 _ _ fact175 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact885 : ¬(CompactSpace (sp15)) :=
  propLogic31 _ _ fact176 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact886 : LocallyCompactSpace (sp15) :=
  propLogic33 _ _ fact177 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact887 : ¬(PrespectralSpace (sp15)) :=
  propLogic31 _ _ fact178 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact888 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic31 _ _ fact179 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact889 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic31 _ _ fact180 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact890 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h1903 : Nonempty (sp40) := condition873
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact891 : ¬(Finite (sp15)) :=
  propLogic31 _ _ fact182 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact892 : ¬(Countable (sp15)) :=
  propLogic31 _ _ fact183 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact893 : FirstCountableTopology (sp15) :=
  propLogic33 _ _ fact184 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact894 : ¬(SecondCountableTopology (sp15)) :=
  propLogic31 _ _ fact185 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact895 : BaireSpace (sp15) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact896 : T0Space (sp15) :=
  propLogic33 _ _ fact187 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact897 : TopologyByExample.TDSpace (sp55) :=
  propLogic13 _ _ _ Shared03.fact430 Shared03.fact755 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact898 : ¬(T1Space (sp55)) :=
  have _h1920 : Nonempty TopologyByExample.LongRay := condition261
  have _h1921 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic38 _ _ _ Shared00.fact495 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact899 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1924 : Nonempty TopologyByExample.LongRay := condition261
  have _h1925 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic69 _ _ _ Shared00.fact489 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact900 : ¬(T2Space (sp55)) :=
  have _h1928 : Nonempty TopologyByExample.LongRay := condition261
  have _h1929 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic38 _ _ _ Shared00.fact496 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact901 : TopologyByExample.DSpace (sp55) :=
  propLogic13 _ _ _ Shared03.fact439 Shared03.fact713 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact902 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic13 _ _ _ Shared03.fact447 Shared03.fact715 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact903 : TopologyByExample.SoberSpace (sp55) :=
  propLogic13 _ _ _ Shared03.fact445 Shared03.fact714 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact904 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h1938 : Nonempty TopologyByExample.LongRay := condition261
  have _h1939 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ Shared03.fact417 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact905 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h1942 : Nonempty TopologyByExample.LongRay := condition261
  have _h1943 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic47 _ _ _ _ _ Shared03.fact443 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact906 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h1946 : Nonempty TopologyByExample.LongRay := condition261
  have _h1947 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ Shared03.fact424 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact907 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h1950 : Nonempty TopologyByExample.LongRay := condition261
  have _h1951 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ Shared03.fact431 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact908 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic13 _ _ _ Shared03.fact435 Shared03.fact131 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact909 : ¬(CompactSpace (sp55)) :=
  have _h1956 : Nonempty TopologyByExample.LongRay := condition261
  have _h1957 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ Shared03.fact433 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact910 : LocallyCompactSpace (sp55) :=
  propLogic13 _ _ _ Shared03.fact434 Shared03.fact130 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact911 : ¬(PrespectralSpace (sp55)) :=
  have _h1962 : Nonempty TopologyByExample.LongRay := condition261
  have _h1963 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ Shared03.fact423 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact912 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h1966 : Nonempty TopologyByExample.LongRay := condition261
  have _h1967 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic42 _ _ _ _ _ Shared03.fact108 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact913 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h1970 : Nonempty TopologyByExample.LongRay := condition261
  have _h1971 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ Shared03.fact442 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact914 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1974 : Nonempty TopologyByExample.LongRay := condition261
  have _h1975 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ Shared03.fact422 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact915 : ¬(Finite (sp55)) :=
  have _h1978 : Nonempty TopologyByExample.LongRay := condition261
  have _h1979 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ Shared03.fact440 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact916 : ¬(Countable (sp55)) :=
  have _h1982 : Nonempty TopologyByExample.LongRay := condition261
  have _h1983 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic28 _ _ _ Shared03.fact438 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact917 : FirstCountableTopology (sp55) :=
  propLogic13 _ _ _ Shared03.fact441 Shared03.fact740 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact918 : ¬(SecondCountableTopology (sp55)) :=
  have _h1988 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic19 _ _ Shared03.fact444 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact919 : BaireSpace (sp55) :=
  have _h1991 : Nonempty TopologyByExample.LongRay := condition261
  have _h1992 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition817
  propLogic65 _ _ _ _ _ _ _ Shared03.fact429 Shared03.fact130 Shared03.fact715 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact920 : T0Space (sp55) :=
  propLogic13 _ _ _ Shared03.fact446 Shared03.fact199 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact921 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic31 _ _ Shared02.fact1271 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact922 : ¬(T1Space (sp36)) :=
  have _h1999 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition262
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact923 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h2002 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition262
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact924 : ¬(T2Space (sp36)) :=
  have _h2005 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition262
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact925 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic31 _ _ Shared02.fact1257 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact926 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic31 _ _ Shared02.fact1274 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact927 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic31 _ _ Shared02.fact1269 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact928 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic30 _ _ Shared02.fact1226 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact929 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic36 _ _ _ Shared02.fact1266 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact930 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic31 _ _ Shared02.fact1234 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact931 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic31 _ _ Shared02.fact1239 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact932 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic33 _ _ Shared02.fact1252 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact933 : ¬(CompactSpace (sp36)) :=
  propLogic31 _ _ Shared02.fact1243 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact934 : LocallyCompactSpace (sp36) :=
  propLogic33 _ _ Shared02.fact1262 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact935 : ¬(PrespectralSpace (sp36)) :=
  propLogic31 _ _ Shared02.fact1244 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact936 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic33 _ _ Shared02.fact1241 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact937 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic31 _ _ Shared02.fact1264 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact938 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h2034 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition262
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact939 : ¬(Finite (sp36)) :=
  propLogic31 _ _ Shared02.fact1259 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact940 : ¬(Countable (sp36)) :=
  propLogic31 _ _ Shared02.fact1256 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact941 : FirstCountableTopology (sp36) :=
  propLogic33 _ _ Shared02.fact1261 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact942 : ¬(SecondCountableTopology (sp36)) :=
  propLogic31 _ _ Shared02.fact1268 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact943 : BaireSpace (sp36) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact944 : T0Space (sp36) :=
  propLogic33 _ _ Shared02.fact1273 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact945 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic31 _ _ fact188 («conditional_rule.closed-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition946 : Nonempty (sp44) := by
  have h2052 : Nonempty TopologyByExample.LongRay := condition261
  let : Nonempty TopologyByExample.LongRay := h2052
  have h2051 : Nonempty (sp44) := inferInstance
  exact h2051
private theorem fact947 : ¬(T1Space (sp19)) :=
  have _h2053 : Nonempty (sp44) := condition946
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact948 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2056 : Nonempty (sp44) := condition946
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact949 : ¬(T2Space (sp19)) :=
  have _h2059 : Nonempty (sp44) := condition946
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact950 : TopologyByExample.DSpace (sp19) :=
  propLogic33 _ _ fact192 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact951 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic31 _ _ fact193 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact952 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic31 _ _ fact194 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact953 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic30 _ _ fact195 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact954 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic36 _ _ _ fact196 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact955 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic31 _ _ fact197 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact956 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic31 _ _ fact198 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact957 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic33 _ _ fact199 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact958 : ¬(CompactSpace (sp19)) :=
  propLogic31 _ _ fact200 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact959 : LocallyCompactSpace (sp19) :=
  propLogic33 _ _ fact201 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact960 : ¬(PrespectralSpace (sp19)) :=
  propLogic31 _ _ fact202 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact961 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic33 _ _ fact203 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact962 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic31 _ _ fact204 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact963 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2088 : Nonempty (sp44) := condition946
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact964 : ¬(Finite (sp19)) :=
  propLogic31 _ _ fact206 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact965 : ¬(Countable (sp19)) :=
  propLogic31 _ _ fact207 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact966 : FirstCountableTopology (sp19) :=
  propLogic33 _ _ fact208 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact967 : ¬(SecondCountableTopology (sp19)) :=
  propLogic31 _ _ fact209 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact968 : BaireSpace (sp19) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact969 : T0Space (sp19) :=
  propLogic33 _ _ fact211 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact970 : TopologyByExample.TDSpace (sp48) :=
  propLogic33 _ _ fact236 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact971 : ¬(T1Space (sp48)) :=
  have _h2105 : Nonempty (sp69) := condition287
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact972 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2108 : Nonempty (sp69) := condition287
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact973 : ¬(T2Space (sp48)) :=
  have _h2111 : Nonempty (sp69) := condition287
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact974 : TopologyByExample.DSpace (sp48) :=
  propLogic33 _ _ fact240 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact975 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic31 _ _ fact241 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact976 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic31 _ _ fact242 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact977 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic30 _ _ fact243 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact978 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic36 _ _ _ fact244 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact979 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic31 _ _ fact245 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact980 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic31 _ _ fact246 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact981 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic33 _ _ fact247 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact982 : ¬(CompactSpace (sp48)) :=
  propLogic31 _ _ fact248 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact983 : LocallyCompactSpace (sp48) :=
  propLogic33 _ _ fact249 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact984 : ¬(PrespectralSpace (sp48)) :=
  propLogic31 _ _ fact250 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact985 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic33 _ _ fact251 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact986 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic31 _ _ fact252 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact987 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2140 : Nonempty (sp69) := condition287
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact988 : ¬(Finite (sp48)) :=
  propLogic31 _ _ fact254 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact989 : ¬(Countable (sp48)) :=
  propLogic31 _ _ fact255 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact990 : FirstCountableTopology (sp48) :=
  propLogic33 _ _ fact256 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact991 : ¬(SecondCountableTopology (sp48)) :=
  propLogic31 _ _ fact257 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact992 : BaireSpace (sp48) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact993 : T0Space (sp48) :=
  propLogic33 _ _ fact259 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact994 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic38 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact995 : ¬(T1Space (sp62)) :=
  propLogic38 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact996 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic38 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact997 : ¬(T2Space (sp62)) :=
  propLogic38 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact998 : TopologyByExample.DSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact439 Shared03.fact1023 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact999 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact447 Shared03.fact1025 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1000 : TopologyByExample.SoberSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact445 Shared03.fact1024 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1001 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic28 _ _ _ Shared03.fact417 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1002 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact443 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1003 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact424 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1004 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact431 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1005 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact435 Shared03.fact125 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1006 : ¬(CompactSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact433 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1007 : LocallyCompactSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact434 Shared03.fact124 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1008 : ¬(PrespectralSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact423 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1009 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact432 Shared03.fact1181 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1010 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact442 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1011 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact422 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1012 : ¬(Finite (sp62)) :=
  propLogic28 _ _ _ Shared03.fact440 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1013 : ¬(Countable (sp62)) :=
  propLogic28 _ _ _ Shared03.fact438 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1014 : FirstCountableTopology (sp62) :=
  propLogic64 _ _ _ Shared03.fact441 Shared03.fact1045 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1015 : ¬(SecondCountableTopology (sp62)) :=
  propLogic28 _ _ _ Shared03.fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1016 : BaireSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact429 Shared02.fact450 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1017 : T0Space (sp62) :=
  propLogic64 _ _ _ Shared03.fact446 Shared03.fact90 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1018 : TopologyByExample.TDSpace (sp66) :=
  propLogic22 _ _ Shared03.fact430 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1019 : ¬(T1Space (sp66)) :=
  have _h2205 : Nonempty TopologyByExample.LongRay := condition261
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1020 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h2208 : Nonempty TopologyByExample.LongRay := condition261
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1021 : ¬(T2Space (sp66)) :=
  have _h2211 : Nonempty TopologyByExample.LongRay := condition261
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1022 : TopologyByExample.DSpace (sp66) :=
  propLogic22 _ _ Shared03.fact439 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1023 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic22 _ _ Shared03.fact447 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1024 : TopologyByExample.SoberSpace (sp66) :=
  propLogic22 _ _ Shared03.fact445 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1025 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic19 _ _ Shared03.fact417 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1026 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic109 _ _ _ Shared03.fact443 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1027 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic18 _ _ Shared03.fact424 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1028 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic18 _ _ Shared03.fact431 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1029 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic22 _ _ Shared03.fact435 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1030 : ¬(CompactSpace (sp66)) :=
  propLogic18 _ _ Shared03.fact433 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1031 : LocallyCompactSpace (sp66) :=
  propLogic22 _ _ Shared03.fact434 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1032 : ¬(PrespectralSpace (sp66)) :=
  propLogic18 _ _ Shared03.fact423 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1033 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic22 _ _ Shared03.fact432 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1034 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic18 _ _ Shared03.fact442 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1035 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h2240 : Nonempty TopologyByExample.LongRay := condition261
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1036 : ¬(Finite (sp66)) :=
  propLogic18 _ _ Shared03.fact440 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1037 : ¬(Countable (sp66)) :=
  propLogic18 _ _ Shared03.fact438 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1038 : FirstCountableTopology (sp66) :=
  propLogic22 _ _ Shared03.fact441 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1039 : ¬(SecondCountableTopology (sp66)) :=
  propLogic18 _ _ Shared03.fact444 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1040 : BaireSpace (sp66) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1041 : T0Space (sp66) :=
  propLogic22 _ _ Shared03.fact446 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1042 : TopologyByExample.TDSpace (sp67) :=
  propLogic33 _ _ Shared03.fact430 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1043 : ¬(T1Space (sp67)) :=
  have _h2257 : Nonempty TopologyByExample.LongRay := condition261
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1044 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h2260 : Nonempty TopologyByExample.LongRay := condition261
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1045 : ¬(T2Space (sp67)) :=
  have _h2263 : Nonempty TopologyByExample.LongRay := condition261
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1046 : TopologyByExample.DSpace (sp67) :=
  propLogic33 _ _ Shared03.fact439 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1047 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic33 _ _ Shared03.fact447 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1048 : TopologyByExample.SoberSpace (sp67) :=
  propLogic33 _ _ Shared03.fact445 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1049 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic31 _ _ Shared03.fact417 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1050 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic31 _ _ Shared03.fact443 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1051 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic31 _ _ Shared03.fact424 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1052 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic31 _ _ Shared03.fact431 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1053 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic33 _ _ Shared03.fact435 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1054 : CompactSpace (sp67) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1055 : LocallyCompactSpace (sp67) :=
  propLogic33 _ _ Shared03.fact434 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1056 : ¬(PrespectralSpace (sp67)) :=
  propLogic31 _ _ Shared03.fact423 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1057 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic33 _ _ Shared03.fact432 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1058 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic31 _ _ Shared03.fact442 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1059 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h2292 : Nonempty TopologyByExample.LongRay := condition261
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1060 : ¬(Finite (sp67)) :=
  propLogic31 _ _ Shared03.fact440 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1061 : ¬(Countable (sp67)) :=
  propLogic31 _ _ Shared03.fact438 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1062 : FirstCountableTopology (sp67) :=
  propLogic33 _ _ Shared03.fact441 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1063 : ¬(SecondCountableTopology (sp67)) :=
  propLogic31 _ _ Shared03.fact444 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1064 : BaireSpace (sp67) :=
  propLogic33 _ _ Shared03.fact429 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1065 : T0Space (sp67) :=
  propLogic33 _ _ Shared03.fact446 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1066 : TopologyByExample.TDSpace (sp24) :=
  propLogic32 _ _ _ Shared02.fact416 Shared01.fact859 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1067 : ¬(T1Space (sp24)) :=
  propLogic29 _ _ _ Shared01.fact862 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1068 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic29 _ _ _ Shared01.fact850 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1069 : ¬(T2Space (sp24)) :=
  propLogic29 _ _ _ Shared01.fact863 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1070 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic29 _ _ _ Shared01.fact846 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1071 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic29 _ _ _ Shared01.fact864 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1072 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic29 _ _ _ Shared01.fact857 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1073 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic35 _ _ _ Shared02.fact389 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1074 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic35 _ _ _ Shared02.fact417 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1075 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic35 _ _ _ Shared02.fact395 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1076 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic35 _ _ _ Shared02.fact394 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1077 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic35 _ _ _ Shared02.fact406 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1078 : ¬(CompactSpace (sp24)) :=
  propLogic35 _ _ _ Shared02.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1079 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic35 _ _ _ Shared02.fact393 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1080 : ¬(PrespectralSpace (sp24)) :=
  propLogic35 _ _ _ Shared02.fact402 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1081 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic29 _ _ _ Shared01.fact844 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1082 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic35 _ _ _ Shared02.fact415 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1083 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic35 _ _ _ Shared02.fact420 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1084 : ¬(Finite (sp24)) :=
  propLogic35 _ _ _ Shared02.fact412 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1085 : ¬(Countable (sp24)) :=
  propLogic35 _ _ _ Shared02.fact409 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1086 : FirstCountableTopology (sp24) :=
  propLogic32 _ _ _ Shared02.fact414 Shared01.fact849 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1087 : SecondCountableTopology (sp24) :=
  propLogic32 _ _ _ Shared02.fact413 Shared01.fact853 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1088 : BaireSpace (sp24) :=
  propLogic32 _ _ _ Shared02.fact396 Shared01.fact843 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1089 : T0Space (sp24) :=
  propLogic32 _ _ _ Shared02.fact418 Shared01.fact860 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1090 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic29 _ _ _ Shared03.fact1055 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1091 : ¬(T1Space (sp32)) :=
  propLogic29 _ _ _ Shared03.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1092 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic29 _ _ _ Shared03.fact1048 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1093 : ¬(T2Space (sp32)) :=
  propLogic29 _ _ _ Shared03.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1094 : TopologyByExample.DSpace (sp32) :=
  propLogic32 _ _ _ Shared02.fact410 Shared03.fact1041 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1095 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic32 _ _ _ Shared02.fact419 Shared03.fact1063 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1096 : TopologyByExample.SoberSpace (sp32) :=
  propLogic32 _ _ _ Shared02.fact405 Shared03.fact1054 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1097 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic35 _ _ _ Shared02.fact389 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1098 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic35 _ _ _ Shared02.fact417 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1099 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic35 _ _ _ Shared02.fact395 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1100 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic35 _ _ _ Shared02.fact394 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1101 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic35 _ _ _ Shared02.fact406 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1102 : ¬(CompactSpace (sp32)) :=
  propLogic35 _ _ _ Shared02.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1103 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic35 _ _ _ Shared02.fact393 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1104 : ¬(PrespectralSpace (sp32)) :=
  propLogic35 _ _ _ Shared02.fact402 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1105 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic29 _ _ _ Shared03.fact1033 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1106 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic35 _ _ _ Shared02.fact415 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1107 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic35 _ _ _ Shared02.fact420 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1108 : ¬(Finite (sp32)) :=
  propLogic35 _ _ _ Shared02.fact412 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1109 : ¬(Countable (sp32)) :=
  propLogic35 _ _ _ Shared02.fact409 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1110 : FirstCountableTopology (sp32) :=
  propLogic32 _ _ _ Shared02.fact414 Shared03.fact1046 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1111 : SecondCountableTopology (sp32) :=
  propLogic32 _ _ _ Shared02.fact413 Shared03.fact1052 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1112 : BaireSpace (sp32) :=
  propLogic32 _ _ _ Shared02.fact396 Shared03.fact1026 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1113 : T0Space (sp32) :=
  propLogic32 _ _ _ Shared02.fact418 Shared03.fact1057 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1114 : TopologyByExample.TDSpace (sp6) :=
  propLogic33 _ _ fact1066 («conditional_rule.open-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1115 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2407 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1116 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2408 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1115
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2408
  have h2409 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition411
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2409
  have h2406 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1117 : Nonempty (sp24) := by
  have h2410 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1116
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2410
  have h2405 : Nonempty (sp24) := inferInstance
  exact h2405
private theorem fact1118 : ¬(T1Space (sp6)) :=
  have _h2411 : Nonempty (sp24) := condition1117
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp24)))
private theorem fact1119 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2414 : Nonempty (sp24) := condition1117
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp24)))
private theorem fact1120 : ¬(T2Space (sp6)) :=
  have _h2417 : Nonempty (sp24) := condition1117
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp24)))
private theorem fact1121 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic31 _ _ fact1070 («conditional_rule.open-extension-d-space» (X := (sp24)))
private theorem fact1122 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic31 _ _ fact1071 («conditional_rule.open-extension-well-filtered» (X := (sp24)))
private theorem fact1123 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic31 _ _ fact1072 («conditional_rule.open-extension-sober» (X := (sp24)))
private theorem fact1124 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic31 _ _ fact1073 («conditional_rule.open-extension-alexandrov» (X := (sp24)))
private theorem fact1125 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic31 _ _ fact1074 («conditional_rule.open-extension-scott» (X := (sp24)))
private theorem fact1126 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic31 _ _ fact1075 («conditional_rule.open-extension-b-space» (X := (sp24)))
private theorem fact1127 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic31 _ _ fact1076 («conditional_rule.open-extension-c-space» (X := (sp24)))
private theorem fact1128 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic31 _ _ fact1077 («conditional_rule.open-extension-core-compact» (X := (sp24)))
private theorem fact1129 : CompactSpace (sp6) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp24)))
private theorem fact1130 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic31 _ _ fact1079 («conditional_rule.open-extension-locally-compact» (X := (sp24)))
private theorem fact1131 : ¬(PrespectralSpace (sp6)) :=
  propLogic31 _ _ fact1080 («conditional_rule.open-extension-compact-open-basis» (X := (sp24)))
private theorem fact1132 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic31 _ _ fact1081 («conditional_rule.open-extension-coherent» (X := (sp24)))
private theorem fact1133 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic31 _ _ fact1082 («conditional_rule.open-extension-noetherian» (X := (sp24)))
private theorem fact1134 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2446 : Nonempty (sp24) := condition1117
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact1135 : ¬(Finite (sp6)) :=
  propLogic31 _ _ fact1084 («conditional_rule.open-extension-finite» (X := (sp24)))
private theorem fact1136 : ¬(Countable (sp6)) :=
  propLogic31 _ _ fact1085 («conditional_rule.open-extension-countable» (X := (sp24)))
private theorem fact1137 : FirstCountableTopology (sp6) :=
  propLogic33 _ _ fact1086 («conditional_rule.open-extension-first-countable» (X := (sp24)))
private theorem fact1138 : SecondCountableTopology (sp6) :=
  propLogic33 _ _ fact1087 («conditional_rule.open-extension-second-countable» (X := (sp24)))
private theorem fact1139 : BaireSpace (sp6) :=
  propLogic33 _ _ fact1088 («conditional_rule.open-extension-baire» (X := (sp24)))
private theorem fact1140 : T0Space (sp6) :=
  propLogic33 _ _ fact1089 («conditional_rule.open-extension-t0» (X := (sp24)))
private theorem fact1141 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic31 _ _ fact1090 («conditional_rule.open-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1142 : Nonempty TopologyByExample.Telophase := by
  have h2465 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1143 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2466 : Nonempty TopologyByExample.Telophase := condition1142
  let : Nonempty TopologyByExample.Telophase := h2466
  have h2467 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  let : Nonempty TopologyByExample.NatTopScottSpace := h2467
  have h2464 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1144 : Nonempty (sp32) := by
  have h2468 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1143
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2468
  have h2463 : Nonempty (sp32) := inferInstance
  exact h2463
private theorem fact1145 : ¬(T1Space (sp12)) :=
  have _h2469 : Nonempty (sp32) := condition1144
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact1146 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2472 : Nonempty (sp32) := condition1144
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact1147 : ¬(T2Space (sp12)) :=
  have _h2475 : Nonempty (sp32) := condition1144
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact1148 : TopologyByExample.DSpace (sp12) :=
  propLogic33 _ _ fact1094 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact1149 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic33 _ _ fact1095 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact1150 : TopologyByExample.SoberSpace (sp12) :=
  propLogic33 _ _ fact1096 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact1151 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic31 _ _ fact1097 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact1152 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic31 _ _ fact1098 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact1153 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic31 _ _ fact1099 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact1154 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic31 _ _ fact1100 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact1155 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic31 _ _ fact1101 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact1156 : CompactSpace (sp12) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact1157 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic31 _ _ fact1103 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact1158 : ¬(PrespectralSpace (sp12)) :=
  propLogic31 _ _ fact1104 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact1159 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic31 _ _ fact1105 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact1160 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic31 _ _ fact1106 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact1161 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2504 : Nonempty (sp32) := condition1144
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1162 : ¬(Finite (sp12)) :=
  propLogic31 _ _ fact1108 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact1163 : ¬(Countable (sp12)) :=
  propLogic31 _ _ fact1109 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact1164 : FirstCountableTopology (sp12) :=
  propLogic33 _ _ fact1110 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact1165 : SecondCountableTopology (sp12) :=
  propLogic33 _ _ fact1111 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact1166 : BaireSpace (sp12) :=
  propLogic33 _ _ fact1112 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact1167 : T0Space (sp12) :=
  propLogic33 _ _ fact1113 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact1168 : TopologyByExample.TDSpace (sp26) :=
  propLogic33 _ _ Shared03.fact1152 («conditional_rule.closed-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1169 : Nonempty (sp53) := by
  have h2522 : Nonempty (sp71) := condition24
  let : Nonempty (sp71) := h2522
  have h2523 : Nonempty TopologyByExample.NatUpperSpace := condition25
  let : Nonempty TopologyByExample.NatUpperSpace := h2523
  have h2521 : Nonempty (sp53) := inferInstance
  exact h2521
private theorem fact1170 : ¬(T1Space (sp26)) :=
  have _h2524 : Nonempty (sp53) := condition1169
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1171 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h2527 : Nonempty (sp53) := condition1169
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1172 : ¬(T2Space (sp26)) :=
  have _h2530 : Nonempty (sp53) := condition1169
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1173 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic31 _ _ Shared03.fact1146 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1174 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic31 _ _ fact30 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1175 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic31 _ _ fact32 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1176 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic30 _ _ fact311 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1177 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic36 _ _ _ fact312 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1178 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic31 _ _ fact313 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1179 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic31 _ _ fact314 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1180 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic33 _ _ Shared03.fact1143 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1181 : ¬(CompactSpace (sp26)) :=
  propLogic31 _ _ fact52 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1182 : LocallyCompactSpace (sp26) :=
  propLogic33 _ _ fact56 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1183 : ¬(PrespectralSpace (sp26)) :=
  propLogic31 _ _ fact315 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1184 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic31 _ _ fact59 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1185 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic31 _ _ fact316 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1186 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h2559 : Nonempty (sp53) := condition1169
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1187 : ¬(Finite (sp26)) :=
  propLogic31 _ _ fact318 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1188 : ¬(Countable (sp26)) :=
  propLogic31 _ _ fact319 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1189 : FirstCountableTopology (sp26) :=
  propLogic33 _ _ fact321 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1190 : SecondCountableTopology (sp26) :=
  propLogic33 _ _ fact323 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1191 : BaireSpace (sp26) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1192 : T0Space (sp26) :=
  propLogic33 _ _ Shared03.fact1156 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1193 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic31 _ _ fact324 («conditional_rule.closed-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1194 : Nonempty (sp30) := by
  have h2577 : Nonempty (sp71) := condition24
  let : Nonempty (sp71) := h2577
  have h2576 : Nonempty (sp30) := inferInstance
  exact h2576
private theorem fact1195 : ¬(T1Space (sp9)) :=
  have _h2578 : Nonempty (sp30) := condition1194
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact1196 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h2581 : Nonempty (sp30) := condition1194
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact1197 : ¬(T2Space (sp9)) :=
  have _h2584 : Nonempty (sp30) := condition1194
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact1198 : TopologyByExample.DSpace (sp9) :=
  propLogic33 _ _ fact328 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1199 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic31 _ _ fact329 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1200 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic31 _ _ fact330 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1201 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic30 _ _ fact331 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1202 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic36 _ _ _ fact332 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1203 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic31 _ _ fact333 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1204 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic31 _ _ fact334 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1205 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic33 _ _ fact335 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1206 : ¬(CompactSpace (sp9)) :=
  propLogic31 _ _ fact336 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1207 : LocallyCompactSpace (sp9) :=
  propLogic33 _ _ fact337 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1208 : ¬(PrespectralSpace (sp9)) :=
  propLogic31 _ _ fact338 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1209 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic31 _ _ fact339 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1210 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic31 _ _ fact340 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1211 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h2613 : Nonempty (sp30) := condition1194
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1212 : ¬(Finite (sp9)) :=
  propLogic31 _ _ fact342 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1213 : ¬(Countable (sp9)) :=
  propLogic31 _ _ fact343 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1214 : FirstCountableTopology (sp9) :=
  propLogic33 _ _ fact344 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1215 : SecondCountableTopology (sp9) :=
  propLogic33 _ _ fact345 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1216 : BaireSpace (sp9) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1217 : T0Space (sp9) :=
  propLogic33 _ _ fact347 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1218 : ¬(TopologyByExample.TDSpace (sp51)) :=
  have _h2628 : Nonempty (sp71) := condition24
  have _h2629 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic38 _ _ _ Shared03.fact91 («conditional_rule.product-t-d» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1219 : ¬(T1Space (sp51)) :=
  have _h2632 : Nonempty (sp71) := condition24
  have _h2633 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic38 _ _ _ Shared03.fact1058 («conditional_rule.product-t1» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1220 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h2636 : Nonempty (sp71) := condition24
  have _h2637 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic67 _ _ _ Shared02.fact428 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1221 : ¬(T2Space (sp51)) :=
  have _h2640 : Nonempty (sp71) := condition24
  have _h2641 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic28 _ _ _ Shared02.fact431 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1222 : TopologyByExample.DSpace (sp51) :=
  propLogic13 _ _ _ Shared02.fact242 Shared03.fact1023 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1223 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic13 _ _ _ Shared02.fact432 Shared03.fact1025 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1224 : TopologyByExample.SoberSpace (sp51) :=
  propLogic13 _ _ _ Shared02.fact430 Shared03.fact1024 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1225 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h2650 : Nonempty (sp71) := condition24
  have _h2651 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic28 _ _ _ Shared02.fact422 («conditional_rule.product-alexandrov» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1226 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h2654 : Nonempty (sp71) := condition24
  have _h2655 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic47 _ _ _ _ _ Shared02.fact429 («conditional_rule.product-scott-transfers» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1227 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h2658 : Nonempty (sp71) := condition24
  have _h2659 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic28 _ _ _ Shared02.fact421 («conditional_rule.product-b-space» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1228 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h2662 : Nonempty (sp71) := condition24
  have _h2663 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic28 _ _ _ Shared02.fact426 («conditional_rule.product-c-space» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1229 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic13 _ _ _ Shared03.fact1142 Shared03.fact125 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1230 : ¬(CompactSpace (sp51)) :=
  have _h2668 : Nonempty (sp71) := condition24
  have _h2669 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic28 _ _ _ Shared02.fact213 («conditional_rule.product-compact» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1231 : LocallyCompactSpace (sp51) :=
  propLogic13 _ _ _ Shared03.fact1141 Shared03.fact124 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1232 : ¬(PrespectralSpace (sp51)) :=
  have _h2674 : Nonempty (sp71) := condition24
  have _h2675 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic28 _ _ _ Shared02.fact217 («conditional_rule.product-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1233 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h2678 : Nonempty (sp71) := condition24
  have _h2679 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic80 _ _ _ _ _ Shared02.fact207 («conditional_rule.product-coherent-transfers» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1234 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h2682 : Nonempty (sp71) := condition24
  have _h2683 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic28 _ _ _ Shared02.fact255 («conditional_rule.product-noetherian» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1235 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h2686 : Nonempty (sp71) := condition24
  have _h2687 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic28 _ _ _ Shared02.fact433 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1236 : ¬(Finite (sp51)) :=
  have _h2690 : Nonempty (sp71) := condition24
  have _h2691 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic28 _ _ _ Shared02.fact427 («conditional_rule.product-finite» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1237 : ¬(Countable (sp51)) :=
  have _h2694 : Nonempty (sp71) := condition24
  have _h2695 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic28 _ _ _ Shared02.fact233 («conditional_rule.product-countable» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1238 : FirstCountableTopology (sp51) :=
  propLogic13 _ _ _ fact320 Shared03.fact1045 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1239 : SecondCountableTopology (sp51) :=
  propLogic13 _ _ _ fact322 Shared03.fact1044 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1240 : BaireSpace (sp51) :=
  have _h2702 : Nonempty (sp71) := condition24
  have _h2703 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic65 _ _ _ _ _ _ _ Shared02.fact424 Shared03.fact124 Shared03.fact1025 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1241 : T0Space (sp51) :=
  propLogic13 _ _ _ Shared03.fact1155 Shared03.fact90 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1242 : TopologyByExample.TDSpace (sp56) :=
  propLogic22 _ _ Shared03.fact1151 («conditional_rule.closed-extension-t-d» (X := (sp71)))
private theorem fact1243 : ¬(T1Space (sp56)) :=
  have _h2710 : Nonempty (sp71) := condition24
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp71)))
private theorem fact1244 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2713 : Nonempty (sp71) := condition24
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp71)))
private theorem fact1245 : ¬(T2Space (sp56)) :=
  have _h2716 : Nonempty (sp71) := condition24
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp71)))
private theorem fact1246 : TopologyByExample.DSpace (sp56) :=
  propLogic22 _ _ Shared02.fact242 («conditional_rule.closed-extension-d-space» (X := (sp71)))
private theorem fact1247 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic22 _ _ Shared02.fact432 («conditional_rule.closed-extension-well-filtered» (X := (sp71)))
private theorem fact1248 : TopologyByExample.SoberSpace (sp56) :=
  propLogic22 _ _ Shared02.fact430 («conditional_rule.closed-extension-sober» (X := (sp71)))
private theorem fact1249 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic19 _ _ Shared02.fact422 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp71)))
private theorem fact1250 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic109 _ _ _ Shared02.fact429 («conditional_rule.closed-extension-scott» (X := (sp71)))
private theorem fact1251 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic18 _ _ Shared02.fact421 («conditional_rule.closed-extension-b-space» (X := (sp71)))
private theorem fact1252 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic18 _ _ Shared02.fact426 («conditional_rule.closed-extension-c-space» (X := (sp71)))
private theorem fact1253 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic22 _ _ Shared03.fact1142 («conditional_rule.closed-extension-core-compact» (X := (sp71)))
private theorem fact1254 : ¬(CompactSpace (sp56)) :=
  propLogic18 _ _ Shared02.fact213 («conditional_rule.closed-extension-compact» (X := (sp71)))
private theorem fact1255 : LocallyCompactSpace (sp56) :=
  propLogic22 _ _ Shared03.fact1141 («conditional_rule.closed-extension-locally-compact» (X := (sp71)))
private theorem fact1256 : ¬(PrespectralSpace (sp56)) :=
  propLogic18 _ _ Shared02.fact217 («conditional_rule.closed-extension-compact-open-basis» (X := (sp71)))
private theorem fact1257 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic18 _ _ Shared02.fact207 («conditional_rule.closed-extension-coherent» (X := (sp71)))
private theorem fact1258 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic18 _ _ Shared02.fact255 («conditional_rule.closed-extension-noetherian» (X := (sp71)))
private theorem fact1259 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2745 : Nonempty (sp71) := condition24
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact1260 : ¬(Finite (sp56)) :=
  propLogic18 _ _ Shared02.fact427 («conditional_rule.closed-extension-finite» (X := (sp71)))
private theorem fact1261 : ¬(Countable (sp56)) :=
  propLogic18 _ _ Shared02.fact233 («conditional_rule.closed-extension-countable» (X := (sp71)))
private theorem fact1262 : FirstCountableTopology (sp56) :=
  propLogic22 _ _ fact320 («conditional_rule.closed-extension-first-countable» (X := (sp71)))
private theorem fact1263 : SecondCountableTopology (sp56) :=
  propLogic22 _ _ fact322 («conditional_rule.closed-extension-second-countable» (X := (sp71)))
private theorem fact1264 : BaireSpace (sp56) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp71)))
private theorem fact1265 : T0Space (sp56) :=
  propLogic22 _ _ Shared03.fact1155 («conditional_rule.closed-extension-t0» (X := (sp71)))
private theorem fact1266 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic31 _ _ fact396 («conditional_rule.closed-extension-t-d» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1267 : Nonempty (sp8) := by
  have h2763 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition513
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2763
  have h2762 : Nonempty (sp8) := inferInstance
  exact h2762
private theorem fact1268 : ¬(T1Space (sp1)) :=
  have _h2764 : Nonempty (sp8) := condition1267
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp8)))
private theorem fact1269 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h2767 : Nonempty (sp8) := condition1267
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp8)))
private theorem fact1270 : ¬(T2Space (sp1)) :=
  have _h2770 : Nonempty (sp8) := condition1267
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp8)))
private theorem fact1271 : TopologyByExample.DSpace (sp1) :=
  propLogic33 _ _ fact401 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1272 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic31 _ _ fact402 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1273 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic31 _ _ fact403 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1274 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic30 _ _ fact404 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1275 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic36 _ _ _ fact405 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1276 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic31 _ _ fact406 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1277 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic31 _ _ fact407 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1278 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic33 _ _ fact409 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1279 : ¬(CompactSpace (sp1)) :=
  propLogic31 _ _ fact413 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1280 : LocallyCompactSpace (sp1) :=
  propLogic33 _ _ fact415 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1281 : PrespectralSpace (sp1) :=
  propLogic33 _ _ fact417 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1282 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic31 _ _ fact419 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1283 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic31 _ _ fact421 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1284 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h2799 : Nonempty (sp8) := condition1267
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact1285 : ¬(Finite (sp1)) :=
  propLogic31 _ _ fact423 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1286 : ¬(Countable (sp1)) :=
  propLogic31 _ _ fact425 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1287 : FirstCountableTopology (sp1) :=
  propLogic33 _ _ fact427 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1288 : SecondCountableTopology (sp1) :=
  propLogic33 _ _ fact429 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1289 : BaireSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1290 : T0Space (sp1) :=
  propLogic33 _ _ fact432 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1291 : TopologyByExample.TDSpace (sp11) :=
  propLogic33 _ _ fact433 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1292 : Nonempty (sp33) := by
  have h2817 : Nonempty TopologyByExample.KhalimskyLine := condition410
  let : Nonempty TopologyByExample.KhalimskyLine := h2817
  have h2816 : Nonempty (sp33) := inferInstance
  exact h2816
private theorem fact1293 : ¬(T1Space (sp11)) :=
  have _h2818 : Nonempty (sp33) := condition1292
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1294 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2821 : Nonempty (sp33) := condition1292
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1295 : ¬(T2Space (sp11)) :=
  have _h2824 : Nonempty (sp33) := condition1292
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1296 : TopologyByExample.DSpace (sp11) :=
  propLogic33 _ _ fact437 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1297 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic31 _ _ fact438 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1298 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic31 _ _ fact439 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1299 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic30 _ _ fact440 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1300 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic36 _ _ _ fact441 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1301 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic31 _ _ fact442 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1302 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic31 _ _ fact443 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1303 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic33 _ _ fact444 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1304 : ¬(CompactSpace (sp11)) :=
  propLogic31 _ _ fact445 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1305 : LocallyCompactSpace (sp11) :=
  propLogic33 _ _ fact446 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1306 : PrespectralSpace (sp11) :=
  propLogic33 _ _ fact447 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1307 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic31 _ _ fact448 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1308 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic31 _ _ fact449 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1309 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2853 : Nonempty (sp33) := condition1292
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1310 : ¬(Finite (sp11)) :=
  propLogic31 _ _ fact451 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1311 : ¬(Countable (sp11)) :=
  propLogic31 _ _ fact452 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1312 : FirstCountableTopology (sp11) :=
  propLogic33 _ _ fact453 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1313 : SecondCountableTopology (sp11) :=
  propLogic33 _ _ fact454 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1314 : BaireSpace (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1315 : T0Space (sp11) :=
  propLogic33 _ _ fact456 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1316 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1317 : ¬(T1Space (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1318 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1319 : ¬(T2Space (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1320 : TopologyByExample.DSpace (sp23) :=
  propLogic45 _ _ _ Shared03.fact1023 fact400 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1321 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic77 _ _ _ Shared03.fact966 Shared02.fact35 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1322 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic45 _ _ _ Shared03.fact1025 fact1321 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1323 : TopologyByExample.SoberSpace (sp52) :=
  propLogic77 _ _ _ Shared03.fact952 Shared02.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1324 : TopologyByExample.SoberSpace (sp23) :=
  propLogic45 _ _ _ Shared03.fact1024 fact1323 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1325 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic41 _ _ _ Shared03.fact92 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1326 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h2889 : Nonempty TopologyByExample.KhalimskyLine := condition410
  have _h2890 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition411
  propLogic95 _ _ _ _ _ Shared03.fact690 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1327 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic43 _ _ _ fact1326 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1328 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h2895 : Nonempty TopologyByExample.KhalimskyLine := condition410
  have _h2896 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition411
  propLogic29 _ _ _ Shared03.fact661 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1329 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic43 _ _ _ fact1328 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1330 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h2901 : Nonempty TopologyByExample.KhalimskyLine := condition410
  have _h2902 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition411
  propLogic29 _ _ _ Shared03.fact660 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1331 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic43 _ _ _ fact1330 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1332 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic45 _ _ _ Shared03.fact125 fact408 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1333 : ¬(CompactSpace (sp23)) :=
  propLogic43 _ _ _ fact412 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1334 : LocallyCompactSpace (sp23) :=
  propLogic45 _ _ _ Shared03.fact124 fact414 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1335 : PrespectralSpace (sp23) :=
  propLogic45 _ _ _ Shared03.fact623 fact416 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1336 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic43 _ _ _ fact418 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1337 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic43 _ _ _ fact420 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1338 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic41 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1339 : ¬(Finite (sp23)) :=
  propLogic41 _ _ _ Shared03.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1340 : ¬(Countable (sp23)) :=
  propLogic43 _ _ _ fact424 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1341 : FirstCountableTopology (sp23) :=
  propLogic45 _ _ _ Shared03.fact1045 fact426 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1342 : SecondCountableTopology (sp23) :=
  propLogic45 _ _ _ Shared03.fact1044 fact428 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1343 : BaireSpace (sp52) :=
  have _h2929 : Nonempty TopologyByExample.KhalimskyLine := condition410
  have _h2930 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition411
  propLogic74 _ _ _ _ _ _ _ Shared03.fact930 Shared03.fact673 Shared02.fact35 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1344 : BaireSpace (sp23) :=
  propLogic45 _ _ _ Shared02.fact450 fact1343 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1345 : T0Space (sp23) :=
  propLogic45 _ _ _ Shared03.fact90 fact431 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1346 : TopologyByExample.TDSpace (sp52) :=
  propLogic77 _ _ _ Shared03.fact954 Shared03.fact697 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1347 : ¬(T1Space (sp52)) :=
  have _h2938 : Nonempty TopologyByExample.KhalimskyLine := condition410
  have _h2939 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition411
  propLogic35 _ _ _ Shared03.fact959 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1348 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h2942 : Nonempty TopologyByExample.KhalimskyLine := condition410
  have _h2943 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition411
  propLogic79 _ _ _ Shared03.fact685 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1349 : ¬(T2Space (sp52)) :=
  have _h2946 : Nonempty TopologyByExample.KhalimskyLine := condition410
  have _h2947 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition411
  propLogic29 _ _ _ Shared03.fact702 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1350 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h2950 : Nonempty TopologyByExample.KhalimskyLine := condition410
  have _h2951 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition411
  propLogic29 _ _ _ Shared03.fact657 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1351 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2954 : Nonempty TopologyByExample.KhalimskyLine := condition410
  have _h2955 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition411
  propLogic29 _ _ _ Shared03.fact655 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1352 : ¬(Finite (sp52)) :=
  have _h2958 : Nonempty TopologyByExample.KhalimskyLine := condition410
  have _h2959 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition411
  propLogic29 _ _ _ Shared03.fact679 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1353 : TopologyByExample.TDSpace (sp59) :=
  propLogic64 _ _ _ Shared02.fact416 Shared03.fact506 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1354 : ¬(T1Space (sp59)) :=
  propLogic38 _ _ _ Shared03.fact507 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1355 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact500 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1356 : ¬(T2Space (sp59)) :=
  propLogic38 _ _ _ Shared03.fact508 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1357 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact497 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1358 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact504 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1359 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic38 _ _ _ Shared03.fact505 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1360 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic28 _ _ _ Shared02.fact389 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1361 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact417 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1362 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact395 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1363 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact394 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1364 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact406 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1365 : ¬(CompactSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1366 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact393 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1367 : ¬(PrespectralSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact402 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1368 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic64 _ _ _ Shared02.fact398 Shared03.fact491 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1369 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact415 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1370 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact420 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1371 : ¬(Finite (sp59)) :=
  propLogic28 _ _ _ Shared02.fact412 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1372 : ¬(Countable (sp59)) :=
  propLogic28 _ _ _ Shared02.fact409 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1373 : FirstCountableTopology (sp59) :=
  propLogic64 _ _ _ Shared02.fact414 Shared03.fact499 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1374 : SecondCountableTopology (sp59) :=
  propLogic64 _ _ _ Shared02.fact413 Shared03.fact502 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1375 : BaireSpace (sp59) :=
  propLogic64 _ _ _ Shared02.fact396 Shared03.fact488 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1376 : T0Space (sp59) :=
  propLogic64 _ _ _ Shared02.fact418 Shared03.fact503 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1377 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic38 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1378 : ¬(T1Space (sp61)) :=
  propLogic38 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1379 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic38 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1380 : ¬(T2Space (sp61)) :=
  propLogic38 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1381 : TopologyByExample.DSpace (sp61) :=
  propLogic64 _ _ _ Shared02.fact410 Shared03.fact1023 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1382 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic64 _ _ _ Shared02.fact419 Shared03.fact1025 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1383 : TopologyByExample.SoberSpace (sp61) :=
  propLogic64 _ _ _ Shared02.fact405 Shared03.fact1024 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1384 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic28 _ _ _ Shared02.fact389 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1385 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic28 _ _ _ Shared02.fact417 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1386 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic28 _ _ _ Shared02.fact395 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1387 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic28 _ _ _ Shared02.fact394 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1388 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic28 _ _ _ Shared02.fact406 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1389 : ¬(CompactSpace (sp61)) :=
  propLogic28 _ _ _ Shared02.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1390 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic28 _ _ _ Shared02.fact393 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1391 : ¬(PrespectralSpace (sp61)) :=
  propLogic28 _ _ _ Shared02.fact402 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1392 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic64 _ _ _ Shared02.fact398 Shared03.fact1181 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1393 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic28 _ _ _ Shared02.fact415 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1394 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic28 _ _ _ Shared02.fact420 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1395 : ¬(Finite (sp61)) :=
  propLogic28 _ _ _ Shared02.fact412 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1396 : ¬(Countable (sp61)) :=
  propLogic28 _ _ _ Shared02.fact409 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1397 : FirstCountableTopology (sp61) :=
  propLogic64 _ _ _ Shared02.fact414 Shared03.fact1045 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1398 : SecondCountableTopology (sp61) :=
  propLogic64 _ _ _ Shared02.fact413 Shared03.fact1044 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1399 : BaireSpace (sp61) :=
  propLogic64 _ _ _ Shared02.fact396 Shared02.fact450 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1400 : T0Space (sp61) :=
  propLogic64 _ _ _ Shared02.fact418 Shared03.fact90 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1401 : TopologyByExample.TDSpace (sp29) :=
  propLogic33 _ _ fact1353 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1402 : Nonempty (sp59) := by
  have h3061 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1115
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3061
  have h3060 : Nonempty (sp59) := inferInstance
  exact h3060
private theorem fact1403 : ¬(T1Space (sp29)) :=
  have _h3062 : Nonempty (sp59) := condition1402
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact1404 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3065 : Nonempty (sp59) := condition1402
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact1405 : ¬(T2Space (sp29)) :=
  have _h3068 : Nonempty (sp59) := condition1402
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact1406 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic31 _ _ fact1357 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact1407 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic31 _ _ fact1358 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact1408 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic31 _ _ fact1359 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact1409 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic31 _ _ fact1360 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact1410 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic31 _ _ fact1361 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact1411 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic31 _ _ fact1362 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact1412 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic31 _ _ fact1363 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact1413 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic31 _ _ fact1364 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact1414 : CompactSpace (sp29) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact1415 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic31 _ _ fact1366 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact1416 : ¬(PrespectralSpace (sp29)) :=
  propLogic31 _ _ fact1367 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact1417 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic33 _ _ fact1368 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact1418 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic31 _ _ fact1369 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact1419 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h3097 : Nonempty (sp59) := condition1402
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1420 : ¬(Finite (sp29)) :=
  propLogic31 _ _ fact1371 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact1421 : ¬(Countable (sp29)) :=
  propLogic31 _ _ fact1372 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact1422 : FirstCountableTopology (sp29) :=
  propLogic33 _ _ fact1373 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact1423 : SecondCountableTopology (sp29) :=
  propLogic33 _ _ fact1374 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact1424 : BaireSpace (sp29) :=
  propLogic33 _ _ fact1375 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact1425 : T0Space (sp29) :=
  propLogic33 _ _ fact1376 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact1426 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic31 _ _ fact1377 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1427 : Nonempty (sp61) := by
  have h3115 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  let : Nonempty TopologyByExample.NatTopScottSpace := h3115
  have h3114 : Nonempty (sp61) := inferInstance
  exact h3114
private theorem fact1428 : ¬(T1Space (sp34)) :=
  have _h3116 : Nonempty (sp61) := condition1427
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact1429 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h3119 : Nonempty (sp61) := condition1427
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact1430 : ¬(T2Space (sp34)) :=
  have _h3122 : Nonempty (sp61) := condition1427
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact1431 : TopologyByExample.DSpace (sp34) :=
  propLogic33 _ _ fact1381 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact1432 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic33 _ _ fact1382 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact1433 : TopologyByExample.SoberSpace (sp34) :=
  propLogic33 _ _ fact1383 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact1434 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic31 _ _ fact1384 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact1435 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic31 _ _ fact1385 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact1436 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic31 _ _ fact1386 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact1437 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic31 _ _ fact1387 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact1438 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic31 _ _ fact1388 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact1439 : CompactSpace (sp34) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact1440 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic31 _ _ fact1390 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact1441 : ¬(PrespectralSpace (sp34)) :=
  propLogic31 _ _ fact1391 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact1442 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic33 _ _ fact1392 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact1443 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic31 _ _ fact1393 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact1444 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h3151 : Nonempty (sp61) := condition1427
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1445 : ¬(Finite (sp34)) :=
  propLogic31 _ _ fact1395 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact1446 : ¬(Countable (sp34)) :=
  propLogic31 _ _ fact1396 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact1447 : FirstCountableTopology (sp34) :=
  propLogic33 _ _ fact1397 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact1448 : SecondCountableTopology (sp34) :=
  propLogic33 _ _ fact1398 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact1449 : BaireSpace (sp34) :=
  propLogic33 _ _ fact1399 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact1450 : T0Space (sp34) :=
  propLogic33 _ _ fact1400 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact1451 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic31 _ _ fact538 («conditional_rule.closed-extension-t-d» (X := (sp13)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1452 : Nonempty (sp13) := by
  have h3169 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  let : Nonempty TopologyByExample.NatTopScottSpace := h3169
  have h3168 : Nonempty (sp13) := inferInstance
  exact h3168
private theorem fact1453 : ¬(T1Space (sp2)) :=
  have _h3170 : Nonempty (sp13) := condition1452
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp13)))
private theorem fact1454 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h3173 : Nonempty (sp13) := condition1452
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp13)))
private theorem fact1455 : ¬(T2Space (sp2)) :=
  have _h3176 : Nonempty (sp13) := condition1452
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp13)))
private theorem fact1456 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic31 _ _ fact543 («conditional_rule.closed-extension-d-space» (X := (sp13)))
private theorem fact1457 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic31 _ _ fact545 («conditional_rule.closed-extension-well-filtered» (X := (sp13)))
private theorem fact1458 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic31 _ _ fact547 («conditional_rule.closed-extension-sober» (X := (sp13)))
private theorem fact1459 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic30 _ _ fact548 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp13)))
private theorem fact1460 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic36 _ _ _ fact550 («conditional_rule.closed-extension-scott» (X := (sp13)))
private theorem fact1461 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic31 _ _ fact552 («conditional_rule.closed-extension-b-space» (X := (sp13)))
private theorem fact1462 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic31 _ _ fact554 («conditional_rule.closed-extension-c-space» (X := (sp13)))
private theorem fact1463 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic33 _ _ fact556 («conditional_rule.closed-extension-core-compact» (X := (sp13)))
private theorem fact1464 : ¬(CompactSpace (sp2)) :=
  propLogic31 _ _ fact558 («conditional_rule.closed-extension-compact» (X := (sp13)))
private theorem fact1465 : LocallyCompactSpace (sp2) :=
  propLogic33 _ _ fact560 («conditional_rule.closed-extension-locally-compact» (X := (sp13)))
private theorem fact1466 : PrespectralSpace (sp2) :=
  propLogic33 _ _ fact562 («conditional_rule.closed-extension-compact-open-basis» (X := (sp13)))
private theorem fact1467 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic33 _ _ fact564 («conditional_rule.closed-extension-coherent» (X := (sp13)))
private theorem fact1468 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic31 _ _ fact566 («conditional_rule.closed-extension-noetherian» (X := (sp13)))
private theorem fact1469 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h3205 : Nonempty (sp13) := condition1452
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp13)))
private theorem fact1470 : ¬(Finite (sp2)) :=
  propLogic31 _ _ fact568 («conditional_rule.closed-extension-finite» (X := (sp13)))
private theorem fact1471 : Countable (sp2) :=
  propLogic33 _ _ fact570 («conditional_rule.closed-extension-countable» (X := (sp13)))
private theorem fact1472 : FirstCountableTopology (sp2) :=
  propLogic33 _ _ fact572 («conditional_rule.closed-extension-first-countable» (X := (sp13)))
private theorem fact1473 : SecondCountableTopology (sp2) :=
  propLogic33 _ _ fact574 («conditional_rule.closed-extension-second-countable» (X := (sp13)))
private theorem fact1474 : BaireSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp13)))
private theorem fact1475 : T0Space (sp2) :=
  propLogic33 _ _ fact578 («conditional_rule.closed-extension-t0» (X := (sp13)))
private theorem fact1476 : TopologyByExample.TDSpace (sp17) :=
  propLogic33 _ _ fact579 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1477 : Nonempty (sp41) := by
  have h3223 : Nonempty TopologyByExample.KhalimskyLine := condition410
  let : Nonempty TopologyByExample.KhalimskyLine := h3223
  have h3222 : Nonempty (sp41) := inferInstance
  exact h3222
private theorem fact1478 : ¬(T1Space (sp17)) :=
  have _h3224 : Nonempty (sp41) := condition1477
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1479 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h3227 : Nonempty (sp41) := condition1477
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1480 : ¬(T2Space (sp17)) :=
  have _h3230 : Nonempty (sp41) := condition1477
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1481 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic31 _ _ fact542 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1482 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic31 _ _ fact544 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1483 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic31 _ _ fact546 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1484 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic30 _ _ fact583 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1485 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic36 _ _ _ fact549 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1486 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic31 _ _ fact551 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1487 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic31 _ _ fact553 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1488 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic33 _ _ fact555 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1489 : ¬(CompactSpace (sp17)) :=
  propLogic31 _ _ fact557 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1490 : LocallyCompactSpace (sp17) :=
  propLogic33 _ _ fact559 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1491 : PrespectralSpace (sp17) :=
  propLogic33 _ _ fact561 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1492 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic33 _ _ fact563 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1493 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic31 _ _ fact565 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1494 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h3259 : Nonempty (sp41) := condition1477
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1495 : ¬(Finite (sp17)) :=
  propLogic31 _ _ fact585 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1496 : Countable (sp17) :=
  propLogic33 _ _ fact569 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1497 : FirstCountableTopology (sp17) :=
  propLogic33 _ _ fact571 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1498 : SecondCountableTopology (sp17) :=
  propLogic33 _ _ fact573 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1499 : BaireSpace (sp17) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1500 : T0Space (sp17) :=
  propLogic33 _ _ fact577 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1501 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic31 _ _ fact586 («conditional_rule.closed-extension-t-d» (X := (sp39)))
private theorem fact1502 : ¬(T1Space (sp14)) :=
  have _h3276 : Nonempty (sp39) := condition665
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1503 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h3279 : Nonempty (sp39) := condition665
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1504 : ¬(T2Space (sp14)) :=
  have _h3282 : Nonempty (sp39) := condition665
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1505 : TopologyByExample.DSpace (sp14) :=
  propLogic33 _ _ fact590 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1506 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic31 _ _ fact591 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1507 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic31 _ _ fact592 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1508 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic30 _ _ fact593 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1509 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic36 _ _ _ fact594 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1510 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic31 _ _ fact595 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1511 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic31 _ _ fact596 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1512 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic33 _ _ fact597 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1513 : ¬(CompactSpace (sp14)) :=
  propLogic31 _ _ fact598 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1514 : LocallyCompactSpace (sp14) :=
  propLogic33 _ _ fact599 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1515 : PrespectralSpace (sp14) :=
  propLogic33 _ _ fact600 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1516 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic33 _ _ fact601 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1517 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic31 _ _ fact602 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1518 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h3311 : Nonempty (sp39) := condition665
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1519 : ¬(Finite (sp14)) :=
  propLogic31 _ _ fact604 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1520 : Countable (sp14) :=
  propLogic33 _ _ fact605 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1521 : FirstCountableTopology (sp14) :=
  propLogic33 _ _ fact606 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1522 : SecondCountableTopology (sp14) :=
  propLogic33 _ _ fact607 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1523 : BaireSpace (sp14) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1524 : T0Space (sp14) :=
  propLogic33 _ _ fact609 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1525 : TopologyByExample.TDSpace (sp43) :=
  propLogic33 _ _ fact610 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1526 : ¬(T1Space (sp43)) :=
  have _h3328 : Nonempty (sp68) := condition690
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1527 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h3331 : Nonempty (sp68) := condition690
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1528 : ¬(T2Space (sp43)) :=
  have _h3334 : Nonempty (sp68) := condition690
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1529 : TopologyByExample.DSpace (sp43) :=
  propLogic33 _ _ fact614 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1530 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic31 _ _ fact615 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1531 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic31 _ _ fact616 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1532 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic30 _ _ fact617 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1533 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic36 _ _ _ fact618 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1534 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic31 _ _ fact619 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1535 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic31 _ _ fact620 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1536 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic33 _ _ fact621 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1537 : ¬(CompactSpace (sp43)) :=
  propLogic31 _ _ fact622 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1538 : LocallyCompactSpace (sp43) :=
  propLogic33 _ _ fact623 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1539 : PrespectralSpace (sp43) :=
  propLogic33 _ _ fact624 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1540 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic33 _ _ fact625 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1541 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic31 _ _ fact626 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1542 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h3363 : Nonempty (sp68) := condition690
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1543 : ¬(Finite (sp43)) :=
  propLogic31 _ _ fact628 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1544 : Countable (sp43) :=
  propLogic33 _ _ fact629 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1545 : FirstCountableTopology (sp43) :=
  propLogic33 _ _ fact630 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1546 : SecondCountableTopology (sp43) :=
  propLogic33 _ _ fact631 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1547 : BaireSpace (sp43) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1548 : T0Space (sp43) :=
  propLogic33 _ _ fact633 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1549 : TopologyByExample.DSpace (sp57) :=
  propLogic32 _ _ _ Shared03.fact1023 Shared03.fact936 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1550 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic32 _ _ _ Shared03.fact1025 Shared03.fact966 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1551 : TopologyByExample.SoberSpace (sp57) :=
  propLogic32 _ _ _ Shared03.fact1024 Shared03.fact952 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1552 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic32 _ _ _ Shared02.fact456 Shared03.fact1418 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1553 : BaireSpace (sp57) :=
  propLogic32 _ _ _ Shared02.fact450 Shared03.fact930 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1554 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic18 _ _ fact664 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1555 : ¬(T1Space (sp3)) :=
  propLogic5 _ _ fact1554 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1556 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic18 _ _ fact670 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1557 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic1 _ _ fact1556 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1558 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp16)))
private theorem fact1559 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp16)) :=
  have _h3400 : Nonempty (sp39) := condition665
  propLogic20 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp39)))
private theorem fact1560 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic19 _ _ fact1559 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp16)))
private theorem fact1561 : ¬(T2Space (sp3)) :=
  propLogic25 _ _ _ fact1558 fact1560 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1562 : TopologyByExample.DSpace (sp3) :=
  propLogic22 _ _ fact669 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1563 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic18 _ _ fact671 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1564 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic19 _ _ fact672 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1565 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic109 _ _ _ fact673 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1566 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic18 _ _ fact674 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1567 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic18 _ _ fact675 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1568 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic22 _ _ fact676 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1569 : CompactSpace (sp3) :=
  propLogic22 _ _ fact677 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1570 : LocallyCompactSpace (sp3) :=
  propLogic22 _ _ fact678 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1571 : PrespectralSpace (sp3) :=
  propLogic22 _ _ fact679 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1572 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic22 _ _ fact680 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1573 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic18 _ _ fact681 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1574 : PreconnectedSpace (sp3) :=
  propLogic0 _ _ fact1558 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact1575 : ¬(IndiscreteTopology (sp3)) :=
  propLogic1 _ _ fact1573 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact1576 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic27 _ _ _ fact1574 fact1575 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact1577 : ¬(Finite (sp3)) :=
  propLogic18 _ _ fact683 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1578 : Countable (sp3) :=
  propLogic22 _ _ fact684 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1579 : FirstCountableTopology (sp3) :=
  propLogic22 _ _ fact685 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1580 : SecondCountableTopology (sp3) :=
  propLogic22 _ _ fact686 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1581 : BaireSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1582 : T0Space (sp3) :=
  propLogic22 _ _ fact688 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1583 : TopologyByExample.TDSpace (sp21) :=
  propLogic22 _ _ fact689 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1584 : TopologyByExample.PathPreconnectedSpace (sp21) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp46)))
private theorem fact1585 : PreconnectedSpace (sp21) :=
  propLogic0 _ _ fact1584 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp21)))
private theorem fact1586 : TopologyByExample.HasIsolatedPoint (sp21) :=
  propLogic15 _ («conditional_rule.closed-extension-isolated-point» (X := (sp46)))
private theorem fact1587 : PreconnectedSpace (sp46) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (sp68)))
private theorem fact1588 : ¬(TotallyDisconnectedSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact349 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1589 : ¬(TopologyByExample.HasDispersionPoint (sp46)) :=
  propLogic121 _ _ fact1588 («conditional_rule.open-extension-dispersion-point» (X := (sp68)))
private theorem fact1590 : ¬(CompletelyNormalSpace (sp68)) :=
  propLogic29 _ _ _ Shared02.fact334 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1591 : ¬(CompletelyNormalSpace (sp46)) :=
  propLogic31 _ _ fact1590 («conditional_rule.open-extension-completely-normal» (X := (sp68)))
private theorem fact1592 : ¬(TopologyByExample.BiconnectedSpace (sp46)) :=
  propLogic123 _ _ _ _ fact691 fact1589 fact1591 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp46)) (h1 := h1) (h3 := h3))
private theorem fact1593 : ¬(TopologyByExample.BiconnectedSpace (sp21)) :=
  propLogic124 _ _ _ fact1587 fact1592 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp46)))
private theorem fact1594 : ¬(Subsingleton (sp21)) :=
  propLogic5 _ _ fact1593 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp21)))
private theorem fact1595 : ¬(T1Space (sp21)) :=
  propLogic81 _ _ _ _ fact1585 fact1586 fact1594 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp21)))
private theorem fact1596 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic18 _ _ fact695 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1597 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic1 _ _ fact1596 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp21)))
private theorem fact1598 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp46)) :=
  have _h3479 : Nonempty (sp68) := condition690
  propLogic20 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1599 : ¬(TopologyByExample.ArcConnectedSpace (sp21)) :=
  propLogic19 _ _ fact1598 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp46)))
private theorem fact1600 : ¬(T2Space (sp21)) :=
  propLogic25 _ _ _ fact1584 fact1599 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp21)))
private theorem fact1601 : TopologyByExample.DSpace (sp21) :=
  propLogic22 _ _ fact694 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1602 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic18 _ _ fact696 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1603 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic19 _ _ fact697 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1604 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic109 _ _ _ fact698 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1605 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic18 _ _ fact699 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1606 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic18 _ _ fact700 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1607 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic22 _ _ fact701 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1608 : CompactSpace (sp21) :=
  propLogic22 _ _ fact702 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1609 : LocallyCompactSpace (sp21) :=
  propLogic22 _ _ fact703 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1610 : PrespectralSpace (sp21) :=
  propLogic22 _ _ fact704 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1611 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic22 _ _ fact705 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1612 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic18 _ _ fact706 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1613 : ¬(IndiscreteTopology (sp21)) :=
  propLogic1 _ _ fact1612 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp21)))
private theorem fact1614 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic27 _ _ _ fact1585 fact1613 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp21)))
private theorem fact1615 : ¬(Finite (sp21)) :=
  propLogic18 _ _ fact708 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1616 : Countable (sp21) :=
  propLogic22 _ _ fact709 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1617 : FirstCountableTopology (sp21) :=
  propLogic22 _ _ fact710 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1618 : SecondCountableTopology (sp21) :=
  propLogic22 _ _ fact711 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1619 : BaireSpace (sp21) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1620 : T0Space (sp21) :=
  propLogic22 _ _ fact713 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1621 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic31 _ _ Shared01.fact1193 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1622 : Nonempty (sp57) := by
  have h3527 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  let : Nonempty TopologyByExample.NatTopScottSpace := h3527
  have h3526 : Nonempty (sp57) := inferInstance
  exact h3526
private theorem fact1623 : ¬(T1Space (sp28)) :=
  have _h3528 : Nonempty (sp57) := condition1622
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1624 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h3531 : Nonempty (sp57) := condition1622
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1625 : ¬(T2Space (sp28)) :=
  have _h3534 : Nonempty (sp57) := condition1622
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1626 : TopologyByExample.DSpace (sp28) :=
  propLogic33 _ _ fact1549 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1627 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic33 _ _ fact1550 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1628 : TopologyByExample.SoberSpace (sp28) :=
  propLogic33 _ _ fact1551 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1629 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic31 _ _ Shared01.fact1178 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1630 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic33 _ _ fact1552 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1631 : TopologyByExample.BSpace (sp28) :=
  propLogic33 _ _ Shared01.fact1179 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1632 : TopologyByExample.CSpace (sp28) :=
  propLogic33 _ _ Shared01.fact1180 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1633 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic33 _ _ Shared01.fact1185 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1634 : CompactSpace (sp28) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1635 : LocallyCompactSpace (sp28) :=
  propLogic33 _ _ Shared01.fact1190 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1636 : PrespectralSpace (sp28) :=
  propLogic33 _ _ Shared01.fact1184 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1637 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic33 _ _ Shared01.fact1182 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1638 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic31 _ _ Shared01.fact1191 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1639 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h3563 : Nonempty (sp57) := condition1622
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1640 : ¬(Finite (sp28)) :=
  propLogic31 _ _ Shared01.fact1187 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1641 : Countable (sp28) :=
  propLogic33 _ _ Shared01.fact1186 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1642 : FirstCountableTopology (sp28) :=
  propLogic33 _ _ Shared01.fact1188 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1643 : SecondCountableTopology (sp28) :=
  propLogic33 _ _ Shared01.fact1192 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1644 : BaireSpace (sp28) :=
  propLogic33 _ _ fact1553 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1645 : T0Space (sp28) :=
  propLogic33 _ _ Shared01.fact1194 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1646 : TopologyByExample.TDSpace (sp64) :=
  propLogic33 _ _ Shared03.fact954 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1647 : ¬(T1Space (sp64)) :=
  have _h3580 : Nonempty TopologyByExample.KhalimskyLine := condition410
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1648 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3583 : Nonempty TopologyByExample.KhalimskyLine := condition410
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1649 : ¬(T2Space (sp64)) :=
  have _h3586 : Nonempty TopologyByExample.KhalimskyLine := condition410
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1650 : TopologyByExample.DSpace (sp64) :=
  propLogic33 _ _ Shared03.fact936 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1651 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic33 _ _ Shared03.fact966 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1652 : TopologyByExample.SoberSpace (sp64) :=
  propLogic33 _ _ Shared03.fact952 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1653 : AlexandrovDiscrete (sp64) :=
  propLogic33 _ _ Shared03.fact126 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1654 : TopologyByExample.ScottTopologySpace (sp64) :=
  propLogic33 _ _ Shared03.fact1418 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1655 : TopologyByExample.BSpace (sp64) :=
  propLogic33 _ _ Shared03.fact928 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1656 : TopologyByExample.CSpace (sp64) :=
  propLogic33 _ _ Shared03.fact932 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1657 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic33 _ _ Shared03.fact128 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1658 : CompactSpace (sp64) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1659 : LocallyCompactSpace (sp64) :=
  propLogic33 _ _ Shared03.fact127 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1660 : PrespectralSpace (sp64) :=
  propLogic33 _ _ Shared03.fact934 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1661 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic33 _ _ Shared03.fact1117 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1662 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic31 _ _ Shared03.fact174 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1663 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3615 : Nonempty TopologyByExample.KhalimskyLine := condition410
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1664 : ¬(Finite (sp64)) :=
  propLogic31 _ _ Shared03.fact938 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1665 : Countable (sp64) :=
  propLogic33 _ _ Shared03.fact144 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1666 : FirstCountableTopology (sp64) :=
  propLogic33 _ _ Shared03.fact940 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1667 : SecondCountableTopology (sp64) :=
  propLogic33 _ _ Shared03.fact949 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1668 : BaireSpace (sp64) :=
  propLogic33 _ _ Shared03.fact930 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1669 : T0Space (sp64) :=
  propLogic33 _ _ Shared03.fact198 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1670 : TopologyByExample.TDSpace (sp0) :=
  propLogic32 _ _ _ fact764 Shared03.fact304 («conditional_rule.sum-t-d» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1671 : ¬(T1Space (sp0)) :=
  propLogic35 _ _ _ fact767 («conditional_rule.sum-t1» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1672 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic35 _ _ _ fact768 («conditional_rule.sum-kc-space» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1673 : ¬(T2Space (sp0)) :=
  propLogic35 _ _ _ fact769 («conditional_rule.sum-t2» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1674 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic35 _ _ _ fact770 («conditional_rule.sum-d-space» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1675 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic35 _ _ _ fact771 («conditional_rule.sum-well-filtered» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1676 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic35 _ _ _ fact772 («conditional_rule.sum-sober» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1677 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic35 _ _ _ fact773 («conditional_rule.sum-alexandrov» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1678 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic35 _ _ _ fact774 («conditional_rule.sum-scott» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1679 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic35 _ _ _ fact775 («conditional_rule.sum-b-space» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1680 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic35 _ _ _ fact776 («conditional_rule.sum-c-space» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1681 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic32 _ _ _ fact777 Shared03.fact292 («conditional_rule.sum-core-compact» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1682 : ¬(CompactSpace (sp0)) :=
  propLogic35 _ _ _ fact778 («conditional_rule.sum-compact» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1683 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic29 _ _ _ Shared03.fact285 («conditional_rule.sum-locally-compact» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1684 : ¬(PrespectralSpace (sp0)) :=
  propLogic35 _ _ _ fact780 («conditional_rule.sum-compact-open-basis» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1685 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic35 _ _ _ fact781 («conditional_rule.sum-coherent» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1686 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic35 _ _ _ fact782 («conditional_rule.sum-noetherian» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1687 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic35 _ _ _ fact783 («conditional_rule.sum-zero-dimensional» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1688 : ¬(Finite (sp0)) :=
  propLogic35 _ _ _ fact784 («conditional_rule.sum-finite» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1689 : ¬(Countable (sp0)) :=
  propLogic35 _ _ _ fact785 («conditional_rule.sum-countable» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1690 : ¬(FirstCountableTopology (sp0)) :=
  propLogic35 _ _ _ fact786 («conditional_rule.sum-first-countable» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1691 : ¬(SecondCountableTopology (sp0)) :=
  propLogic35 _ _ _ fact787 («conditional_rule.sum-second-countable» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1692 : BaireSpace (sp0) :=
  propLogic32 _ _ _ fact788 Shared03.fact284 («conditional_rule.sum-baire» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1693 : T0Space (sp0) :=
  propLogic32 _ _ _ fact789 Shared03.fact306 («conditional_rule.sum-t0» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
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
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared03.fact1153, Shared03.fact1159, fact27, fact29, Shared03.fact1147, fact31, fact33, fact36, fact38, fact49, fact51, Shared03.fact1144, fact53, fact57, fact58, fact60, fact65, fact66, fact69, fact74, fact79, fact82, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true Shared03.fact1153) (dec_false Shared03.fact1159) (dec_false fact27) (dec_false fact29) (dec_false Shared03.fact1147) (dec_false fact31) (dec_false fact33) (dec_false fact36) (dec_false fact38) (dec_false fact49) (dec_false fact51) (dec_true Shared03.fact1144) (dec_false fact53) (dec_true fact57) (dec_false fact58) (dec_false fact60) (dec_false fact65) (dec_false fact66) (dec_false fact69) (dec_false fact74) (dec_false fact79) (dec_false fact82) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared03.fact1157, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared02.fact269, Shared02.fact1409, fact87, fact89, Shared02.fact244, Shared02.fact278, Shared02.fact266, Shared02.fact198, Shared02.fact260, Shared02.fact201, Shared02.fact205, Shared02.fact228, Shared02.fact215, fact91, Shared02.fact219, Shared02.fact209, Shared02.fact257, fact93, Shared02.fact247, Shared02.fact235, Shared02.fact250, Shared02.fact263, fact95⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false Shared02.fact269) (dec_false Shared02.fact1409) (dec_false fact87) (dec_false fact89) (dec_true Shared02.fact244) (dec_false Shared02.fact278) (dec_false Shared02.fact266) (dec_false Shared02.fact198) (dec_false Shared02.fact260) (dec_false Shared02.fact201) (dec_false Shared02.fact205) (dec_true Shared02.fact228) (dec_false Shared02.fact215) (dec_true fact91) (dec_false Shared02.fact219) (dec_false Shared02.fact209) (dec_false Shared02.fact257) (dec_false fact93) (dec_false Shared02.fact247) (dec_false Shared02.fact235) (dec_false Shared02.fact250) (dec_false Shared02.fact263) (dec_false fact95)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared02.fact273, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact96, fact97, fact86, fact88, Shared02.fact243, Shared02.fact277, Shared02.fact265, Shared02.fact197, Shared02.fact259, Shared02.fact200, Shared02.fact204, Shared02.fact227, Shared02.fact214, fact90, Shared02.fact218, Shared02.fact208, Shared02.fact256, fact92, Shared02.fact246, Shared02.fact234, Shared02.fact249, Shared02.fact262, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact96) (dec_true fact97) (dec_false fact86) (dec_false fact88) (dec_true Shared02.fact243) (dec_false Shared02.fact277) (dec_false Shared02.fact265) (dec_false Shared02.fact197) (dec_false Shared02.fact259) (dec_false Shared02.fact200) (dec_false Shared02.fact204) (dec_true Shared02.fact227) (dec_false Shared02.fact214) (dec_true fact90) (dec_false Shared02.fact218) (dec_false Shared02.fact208) (dec_false Shared02.fact256) (dec_false fact92) (dec_false Shared02.fact246) (dec_false Shared02.fact234) (dec_false Shared02.fact249) (dec_false Shared02.fact262) (dec_false fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared02.fact272, realises31⟩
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
-- 00001000000101010000100: sum(long-ray, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises281 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  Core.mk_realises 1091600 (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_true fact199) (dec_false fact200) (dec_true fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact211, realises281⟩
-- 10001000000101010000100: sum(long-ray, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness282 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises282 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  Core.mk_realises 1091601 (dec_true fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_false fact224) (dec_true fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact235, realises282⟩
-- 11001000000101010000100: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness283 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises283 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  Core.mk_realises 1091603 (dec_true fact236) (dec_true fact237) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_true fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_false fact257) (dec_false fact258)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, fact259, realises283⟩
-- 00000000000111010000100: open-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness287 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact260, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises287 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  Core.mk_realises 1095680 (dec_false fact260) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_true fact273) (dec_true fact274) (dec_true fact275) (dec_false fact276) (dec_true fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact285, realises287⟩
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact286, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact286) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_true fact298) (dec_true fact299) (dec_true fact300) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_false fact309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact310, realises290⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact1152, Shared03.fact1158, fact26, fact28, Shared03.fact1146, fact30, fact32, fact311, fact312, fact313, fact314, Shared03.fact1143, fact52, fact56, fact315, fact59, fact316, fact317, fact318, fact319, fact321, fact323, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true Shared03.fact1152) (dec_false Shared03.fact1158) (dec_false fact26) (dec_false fact28) (dec_false Shared03.fact1146) (dec_false fact30) (dec_false fact32) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_true Shared03.fact1143) (dec_false fact52) (dec_true fact56) (dec_false fact315) (dec_false fact59) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_true fact321) (dec_true fact323) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact1156, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_true fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact344) (dec_true fact345) (dec_false fact346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact347, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact348, fact349, fact350, fact351, fact353, fact355, fact357, fact358, fact360, fact362, fact364, fact366, fact368, fact370, fact372, fact374, fact376, fact377, fact378, fact380, fact382, fact384, fact386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact353) (dec_false fact355) (dec_false fact357) (dec_false fact358) (dec_false fact360) (dec_false fact362) (dec_false fact364) (dec_true fact366) (dec_false fact368) (dec_true fact370) (dec_true fact372) (dec_false fact374) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact380) (dec_true fact382) (dec_true fact384) (dec_false fact386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact388, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact389, fact390, fact391, fact392, fact352, fact354, fact356, fact393, fact359, fact361, fact363, fact365, fact367, fact369, fact371, fact373, fact375, fact394, fact395, fact379, fact381, fact383, fact385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact352) (dec_false fact354) (dec_false fact356) (dec_false fact393) (dec_false fact359) (dec_false fact361) (dec_false fact363) (dec_true fact365) (dec_false fact367) (dec_true fact369) (dec_true fact371) (dec_false fact373) (dec_false fact375) (dec_false fact394) (dec_false fact395) (dec_false fact379) (dec_true fact381) (dec_true fact383) (dec_false fact385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact387, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact396, fact397, fact398, fact399, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact409, fact413, fact415, fact417, fact419, fact421, fact422, fact423, fact425, fact427, fact429, fact430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_true fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_true fact409) (dec_false fact413) (dec_true fact415) (dec_true fact417) (dec_false fact419) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact425) (dec_true fact427) (dec_true fact429) (dec_false fact430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact432, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_true fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_false fact445) (dec_true fact446) (dec_true fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_true fact454) (dec_false fact455)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact456, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_true fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_true fact477) (dec_true fact478) (dec_false fact479)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact480, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared02.fact701, fact481, fact482, fact483, Shared02.fact681, Shared02.fact707, Shared02.fact698, Shared02.fact663, Shared02.fact692, Shared02.fact665, Shared02.fact667, Shared02.fact676, Shared02.fact1202, Shared02.fact688, Shared02.fact674, Shared02.fact671, Shared02.fact690, fact484, Shared02.fact683, Shared02.fact678, Shared02.fact686, Shared02.fact695, fact485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false Shared02.fact701) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_true Shared02.fact681) (dec_false Shared02.fact707) (dec_false Shared02.fact698) (dec_false Shared02.fact663) (dec_false Shared02.fact692) (dec_false Shared02.fact665) (dec_false Shared02.fact667) (dec_false Shared02.fact676) (dec_false Shared02.fact1202) (dec_false Shared02.fact688) (dec_false Shared02.fact674) (dec_true Shared02.fact671) (dec_false Shared02.fact690) (dec_false fact484) (dec_false Shared02.fact683) (dec_false Shared02.fact678) (dec_true Shared02.fact686) (dec_true Shared02.fact695) (dec_false fact485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared02.fact704, realises373⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact486, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact486) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_true fact499) (dec_false fact500) (dec_false fact501) (dec_true fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_true fact507) (dec_true fact508) (dec_false fact509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact510, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨Shared02.fact702, fact515, fact516, fact517, Shared02.fact682, Shared02.fact708, Shared02.fact699, Shared02.fact664, Shared02.fact693, Shared02.fact666, Shared02.fact668, Shared02.fact677, Shared02.fact673, Shared02.fact689, Shared02.fact675, Shared02.fact672, Shared02.fact691, fact518, Shared02.fact684, Shared02.fact679, Shared02.fact687, Shared02.fact696, fact519⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false Shared02.fact702) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_true Shared02.fact682) (dec_false Shared02.fact708) (dec_false Shared02.fact699) (dec_false Shared02.fact664) (dec_false Shared02.fact693) (dec_false Shared02.fact666) (dec_false Shared02.fact668) (dec_false Shared02.fact677) (dec_true Shared02.fact673) (dec_false Shared02.fact689) (dec_false Shared02.fact675) (dec_true Shared02.fact672) (dec_false Shared02.fact691) (dec_false fact518) (dec_false Shared02.fact684) (dec_false Shared02.fact679) (dec_true Shared02.fact687) (dec_true Shared02.fact696) (dec_false fact519)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, Shared02.fact705, realises382⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact100, fact99, fact103, fact98, fact106, fact108, fact110, fact523, fact524, fact528, fact527, fact529, fact532, fact526, fact533, fact120, fact534, fact126, fact536, fact129, fact530, fact537, fact136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact100) (dec_true fact99) (dec_true fact103) (dec_true fact98) (dec_true fact106) (dec_true fact108) (dec_true fact110) (dec_false fact523) (dec_false fact524) (dec_false fact528) (dec_false fact527) (dec_false fact529) (dec_false fact532) (dec_false fact526) (dec_false fact533) (dec_true fact120) (dec_false fact534) (dec_false fact126) (dec_false fact536) (dec_true fact129) (dec_true fact530) (dec_true fact537) (dec_false fact136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact138, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact538, fact539, fact540, fact541, fact543, fact545, fact547, fact548, fact550, fact552, fact554, fact556, fact558, fact560, fact562, fact564, fact566, fact567, fact568, fact570, fact572, fact574, fact576⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact543) (dec_false fact545) (dec_false fact547) (dec_false fact548) (dec_false fact550) (dec_false fact552) (dec_false fact554) (dec_true fact556) (dec_false fact558) (dec_true fact560) (dec_true fact562) (dec_true fact564) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_true fact570) (dec_true fact572) (dec_true fact574) (dec_false fact576)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact578, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact579, fact580, fact581, fact582, fact542, fact544, fact546, fact583, fact549, fact551, fact553, fact555, fact557, fact559, fact561, fact563, fact565, fact584, fact585, fact569, fact571, fact573, fact575⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact542) (dec_false fact544) (dec_false fact546) (dec_false fact583) (dec_false fact549) (dec_false fact551) (dec_false fact553) (dec_true fact555) (dec_false fact557) (dec_true fact559) (dec_true fact561) (dec_true fact563) (dec_false fact565) (dec_false fact584) (dec_false fact585) (dec_true fact569) (dec_true fact571) (dec_true fact573) (dec_false fact575)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact577, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_true fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_true fact597) (dec_false fact598) (dec_true fact599) (dec_true fact600) (dec_true fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_true fact605) (dec_true fact606) (dec_true fact607) (dec_false fact608)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact609, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_true fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_true fact621) (dec_false fact622) (dec_true fact623) (dec_true fact624) (dec_true fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_true fact629) (dec_true fact630) (dec_true fact631) (dec_false fact632)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact633, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact644, fact646, fact647, fact648, fact649, fact650, fact652, fact653, fact654, fact655, fact657, fact658, fact659, fact660⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_true fact642) (dec_true fact644) (dec_true fact646) (dec_true fact647) (dec_false fact648) (dec_true fact649) (dec_true fact650) (dec_true fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_true fact657) (dec_true fact658) (dec_true fact659) (dec_false fact660)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact661, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact662, Shared01.fact1156, Shared01.fact1148, Shared01.fact1157, Shared01.fact1145, Shared01.fact1158, Shared01.fact1154, fact663, Shared01.fact1152, fact643, fact645, Shared01.fact1144, Shared01.fact1142, Shared01.fact1149, Shared01.fact1143, fact651, Shared01.fact1150, Shared01.fact1159, Shared01.fact1146, fact656, Shared01.fact1147, Shared01.fact1153, Shared01.fact1141⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact662) (dec_false Shared01.fact1156) (dec_false Shared01.fact1148) (dec_false Shared01.fact1157) (dec_false Shared01.fact1145) (dec_false Shared01.fact1158) (dec_false Shared01.fact1154) (dec_true fact663) (dec_true Shared01.fact1152) (dec_true fact643) (dec_true fact645) (dec_true Shared01.fact1144) (dec_false Shared01.fact1142) (dec_true Shared01.fact1149) (dec_true Shared01.fact1143) (dec_true fact651) (dec_false Shared01.fact1150) (dec_false Shared01.fact1159) (dec_false Shared01.fact1146) (dec_true fact656) (dec_true Shared01.fact1147) (dec_true Shared01.fact1153) (dec_false Shared01.fact1141)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact1155, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact664, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact664) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_true fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_true fact676) (dec_true fact677) (dec_true fact678) (dec_true fact679) (dec_true fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_true fact684) (dec_true fact685) (dec_true fact686) (dec_false fact687)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact688, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact689, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact689) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_true fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_true fact701) (dec_true fact702) (dec_true fact703) (dec_true fact704) (dec_true fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_true fact709) (dec_true fact710) (dec_true fact711) (dec_false fact712)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact713, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact714, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact714) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_true fact723) (dec_true fact724) (dec_true fact725) (dec_true fact726) (dec_true fact727) (dec_true fact728) (dec_true fact729) (dec_true fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_true fact734) (dec_true fact735) (dec_true fact736) (dec_false fact737)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact738, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact739, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact739) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747) (dec_true fact748) (dec_true fact749) (dec_true fact750) (dec_true fact751) (dec_true fact752) (dec_true fact753) (dec_true fact754) (dec_true fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_true fact759) (dec_true fact760) (dec_true fact761) (dec_false fact762)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact763, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact764, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact764) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_false fact778) (dec_true fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact789, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared02.fact270, Shared02.fact275, Shared02.fact254, Shared02.fact276, Shared02.fact245, Shared02.fact279, Shared02.fact267, Shared02.fact199, Shared02.fact261, Shared02.fact202, Shared02.fact206, Shared02.fact229, Shared02.fact216, fact790, Shared02.fact220, Shared02.fact210, Shared02.fact258, Shared02.fact280, Shared02.fact248, Shared02.fact236, Shared02.fact251, Shared02.fact264, Shared02.fact203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false Shared02.fact270) (dec_false Shared02.fact275) (dec_false Shared02.fact254) (dec_false Shared02.fact276) (dec_true Shared02.fact245) (dec_false Shared02.fact279) (dec_false Shared02.fact267) (dec_false Shared02.fact199) (dec_false Shared02.fact261) (dec_false Shared02.fact202) (dec_false Shared02.fact206) (dec_true Shared02.fact229) (dec_false Shared02.fact216) (dec_true fact790) (dec_false Shared02.fact220) (dec_false Shared02.fact210) (dec_false Shared02.fact258) (dec_false Shared02.fact280) (dec_false Shared02.fact248) (dec_false Shared02.fact236) (dec_false Shared02.fact251) (dec_false Shared02.fact264) (dec_true Shared02.fact203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, Shared02.fact274, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_true fact796) (dec_true fact797) (dec_true fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_true fact803) (dec_false fact804) (dec_true fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_true fact814)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact815, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact816, fact818, fact819, fact820, fact822, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact844⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact816) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_true fact822) (dec_true fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830) (dec_true fact832) (dec_true fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_true fact844)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact845, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_true fact850) (dec_true fact851) (dec_true fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_true fact857) (dec_true fact858) (dec_true fact859) (dec_false fact860) (dec_true fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_true fact869)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact870, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨Shared03.fact1149, Shared03.fact1148, fact40, fact871, fact821, fact823, fact54, fact35, fact37, fact48, fact50, Shared03.fact1140, fact831, fact55, fact47, fact861, fact64, fact46, fact68, fact73, fact78, fact81, fact843⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true Shared03.fact1149) (dec_true Shared03.fact1148) (dec_true fact40) (dec_true fact871) (dec_true fact821) (dec_true fact823) (dec_true fact54) (dec_false fact35) (dec_false fact37) (dec_false fact48) (dec_false fact50) (dec_true Shared03.fact1140) (dec_true fact831) (dec_true fact55) (dec_false fact47) (dec_true fact861) (dec_false fact64) (dec_false fact46) (dec_false fact68) (dec_false fact73) (dec_false fact78) (dec_false fact81) (dec_true fact843)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, Shared03.fact1154, realises629⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact872, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact872) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_true fact884) (dec_false fact885) (dec_true fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_true fact893) (dec_false fact894) (dec_true fact895)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact896, realises759⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901) (dec_true fact902) (dec_true fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_true fact908) (dec_false fact909) (dec_true fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917) (dec_false fact918) (dec_true fact919)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact920, realises761⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_true fact932) (dec_false fact933) (dec_true fact934) (dec_false fact935) (dec_true fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_true fact941) (dec_false fact942) (dec_true fact943)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact944, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact945, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact945) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_true fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact957) (dec_false fact958) (dec_true fact959) (dec_false fact960) (dec_true fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_true fact966) (dec_false fact967) (dec_true fact968)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact969, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_true fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_true fact981) (dec_false fact982) (dec_true fact983) (dec_false fact984) (dec_true fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_true fact990) (dec_false fact991) (dec_true fact992)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact993, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_true fact999) (dec_true fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_true fact1005) (dec_false fact1006) (dec_true fact1007) (dec_false fact1008) (dec_true fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_true fact1014) (dec_false fact1015) (dec_true fact1016)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1017, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_true fact1022) (dec_true fact1023) (dec_true fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_true fact1029) (dec_false fact1030) (dec_true fact1031) (dec_false fact1032) (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_true fact1038) (dec_false fact1039) (dec_true fact1040)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1041, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared03.fact430, Shared03.fact413, Shared03.fact418, Shared03.fact412, Shared03.fact439, Shared03.fact447, Shared03.fact445, Shared03.fact417, Shared03.fact443, Shared03.fact424, Shared03.fact431, Shared03.fact435, Shared03.fact433, Shared03.fact434, Shared03.fact423, Shared03.fact432, Shared03.fact442, Shared03.fact422, Shared03.fact440, Shared03.fact438, Shared03.fact441, Shared03.fact444, Shared03.fact429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared03.fact430) (dec_true Shared03.fact413) (dec_true Shared03.fact418) (dec_true Shared03.fact412) (dec_true Shared03.fact439) (dec_true Shared03.fact447) (dec_true Shared03.fact445) (dec_false Shared03.fact417) (dec_false Shared03.fact443) (dec_false Shared03.fact424) (dec_false Shared03.fact431) (dec_true Shared03.fact435) (dec_false Shared03.fact433) (dec_true Shared03.fact434) (dec_false Shared03.fact423) (dec_true Shared03.fact432) (dec_false Shared03.fact442) (dec_false Shared03.fact422) (dec_false Shared03.fact440) (dec_false Shared03.fact438) (dec_true Shared03.fact441) (dec_false Shared03.fact444) (dec_true Shared03.fact429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared03.fact446, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1046) (dec_true fact1047) (dec_true fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_true fact1053) (dec_true fact1054) (dec_true fact1055) (dec_false fact1056) (dec_true fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_true fact1062) (dec_false fact1063) (dec_true fact1064)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1065, realises842⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_true fact1086) (dec_true fact1087) (dec_true fact1088)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1089, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_true fact1094) (dec_true fact1095) (dec_true fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_true fact1110) (dec_true fact1111) (dec_true fact1112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1113, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1114, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1114) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_true fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_true fact1137) (dec_true fact1138) (dec_true fact1139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1140, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1141, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1141) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148) (dec_true fact1149) (dec_true fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_true fact1164) (dec_true fact1165) (dec_true fact1166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1167, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1168, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1168) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_true fact1180) (dec_false fact1181) (dec_true fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_true fact1189) (dec_true fact1190) (dec_true fact1191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1192, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1193, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1193) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_true fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_true fact1205) (dec_false fact1206) (dec_true fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_true fact1214) (dec_true fact1215) (dec_true fact1216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1217, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_true fact1222) (dec_true fact1223) (dec_true fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_true fact1229) (dec_false fact1230) (dec_true fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_true fact1238) (dec_true fact1239) (dec_true fact1240)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1241, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_true fact1246) (dec_true fact1247) (dec_true fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_true fact1253) (dec_false fact1254) (dec_true fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_true fact1262) (dec_true fact1263) (dec_true fact1264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1265, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared03.fact1151, Shared03.fact1150, Shared02.fact428, Shared02.fact431, Shared02.fact242, Shared02.fact432, Shared02.fact430, Shared02.fact422, Shared02.fact429, Shared02.fact421, Shared02.fact426, Shared03.fact1142, Shared02.fact213, Shared03.fact1141, Shared02.fact217, Shared02.fact207, Shared02.fact255, Shared02.fact433, Shared02.fact427, Shared02.fact233, fact320, fact322, Shared02.fact424⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared03.fact1151) (dec_true Shared03.fact1150) (dec_false Shared02.fact428) (dec_false Shared02.fact431) (dec_true Shared02.fact242) (dec_true Shared02.fact432) (dec_true Shared02.fact430) (dec_false Shared02.fact422) (dec_false Shared02.fact429) (dec_false Shared02.fact421) (dec_false Shared02.fact426) (dec_true Shared03.fact1142) (dec_false Shared02.fact213) (dec_true Shared03.fact1141) (dec_false Shared02.fact217) (dec_false Shared02.fact207) (dec_false Shared02.fact255) (dec_false Shared02.fact433) (dec_false Shared02.fact427) (dec_false Shared02.fact233) (dec_true fact320) (dec_true fact322) (dec_true Shared02.fact424)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared03.fact1155, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1266, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1266) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_true fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_true fact1278) (dec_false fact1279) (dec_true fact1280) (dec_true fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287) (dec_true fact1288) (dec_true fact1289)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1290, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1291, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1291) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_true fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_true fact1303) (dec_false fact1304) (dec_true fact1305) (dec_true fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_true fact1312) (dec_true fact1313) (dec_true fact1314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1315, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1316, fact1317, fact1318, fact1319, fact1320, fact1322, fact1324, fact1325, fact1327, fact1329, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_true fact1320) (dec_true fact1322) (dec_true fact1324) (dec_false fact1325) (dec_false fact1327) (dec_false fact1329) (dec_false fact1331) (dec_true fact1332) (dec_false fact1333) (dec_true fact1334) (dec_true fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_true fact1341) (dec_true fact1342) (dec_true fact1344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1345, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1346, fact1347, fact1348, fact1349, fact400, fact1321, fact1323, fact1350, fact1326, fact1328, fact1330, fact408, fact412, fact414, fact416, fact418, fact420, fact1351, fact1352, fact424, fact426, fact428, fact1343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_true fact400) (dec_true fact1321) (dec_true fact1323) (dec_false fact1350) (dec_false fact1326) (dec_false fact1328) (dec_false fact1330) (dec_true fact408) (dec_false fact412) (dec_true fact414) (dec_true fact416) (dec_false fact418) (dec_false fact420) (dec_false fact1351) (dec_false fact1352) (dec_false fact424) (dec_true fact426) (dec_true fact428) (dec_true fact1343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact431, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_true fact1374) (dec_true fact1375)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1376, realises952⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_true fact1382) (dec_true fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_true fact1397) (dec_true fact1398) (dec_true fact1399)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1400, realises955⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1401, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1401) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414) (dec_false fact1415) (dec_false fact1416) (dec_true fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_true fact1422) (dec_true fact1423) (dec_true fact1424)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1425, realises960⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1426, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1426) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_true fact1431) (dec_true fact1432) (dec_true fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_true fact1439) (dec_false fact1440) (dec_false fact1441) (dec_true fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_true fact1447) (dec_true fact1448) (dec_true fact1449)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1450, realises963⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1451, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1451) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_true fact1463) (dec_false fact1464) (dec_true fact1465) (dec_true fact1466) (dec_true fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_true fact1471) (dec_true fact1472) (dec_true fact1473) (dec_true fact1474)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1475, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1476, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1476) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_true fact1488) (dec_false fact1489) (dec_true fact1490) (dec_true fact1491) (dec_true fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_true fact1497) (dec_true fact1498) (dec_true fact1499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1500, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_true fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_true fact1512) (dec_false fact1513) (dec_true fact1514) (dec_true fact1515) (dec_true fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_true fact1521) (dec_true fact1522) (dec_true fact1523)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1524, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_true fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_false fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1548, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared01.fact1193, Shared01.fact1195, Shared01.fact1189, Shared01.fact1196, fact1549, fact1550, fact1551, Shared01.fact1178, fact1552, Shared01.fact1179, Shared01.fact1180, Shared01.fact1185, Shared01.fact1183, Shared01.fact1190, Shared01.fact1184, Shared01.fact1182, Shared01.fact1191, Shared01.fact1197, Shared01.fact1187, Shared01.fact1186, Shared01.fact1188, Shared01.fact1192, fact1553⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared01.fact1193) (dec_false Shared01.fact1195) (dec_false Shared01.fact1189) (dec_false Shared01.fact1196) (dec_true fact1549) (dec_true fact1550) (dec_true fact1551) (dec_false Shared01.fact1178) (dec_true fact1552) (dec_true Shared01.fact1179) (dec_true Shared01.fact1180) (dec_true Shared01.fact1185) (dec_false Shared01.fact1183) (dec_true Shared01.fact1190) (dec_true Shared01.fact1184) (dec_true Shared01.fact1182) (dec_false Shared01.fact1191) (dec_false Shared01.fact1197) (dec_false Shared01.fact1187) (dec_true Shared01.fact1186) (dec_true Shared01.fact1188) (dec_true Shared01.fact1192) (dec_true fact1553)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared01.fact1194, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared03.fact954, Shared03.fact959, Shared03.fact946, Shared03.fact964, Shared03.fact936, Shared03.fact966, Shared03.fact952, Shared03.fact126, Shared03.fact1418, Shared03.fact928, Shared03.fact932, Shared03.fact128, Shared03.fact117, Shared03.fact127, Shared03.fact934, Shared03.fact1117, Shared03.fact174, Shared03.fact945, Shared03.fact938, Shared03.fact144, Shared03.fact940, Shared03.fact949, Shared03.fact930⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared03.fact954) (dec_false Shared03.fact959) (dec_false Shared03.fact946) (dec_false Shared03.fact964) (dec_true Shared03.fact936) (dec_true Shared03.fact966) (dec_true Shared03.fact952) (dec_true Shared03.fact126) (dec_true Shared03.fact1418) (dec_true Shared03.fact928) (dec_true Shared03.fact932) (dec_true Shared03.fact128) (dec_false Shared03.fact117) (dec_true Shared03.fact127) (dec_true Shared03.fact934) (dec_true Shared03.fact1117) (dec_false Shared03.fact174) (dec_false Shared03.fact945) (dec_false Shared03.fact938) (dec_true Shared03.fact144) (dec_true Shared03.fact940) (dec_true Shared03.fact949) (dec_true Shared03.fact930)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact198, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1554, fact1555, fact1557, fact1561, fact1562, fact1556, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1554) (dec_false fact1555) (dec_false fact1557) (dec_false fact1561) (dec_true fact1562) (dec_false fact1556) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_true fact1568) (dec_true fact1569) (dec_true fact1570) (dec_true fact1571) (dec_true fact1572) (dec_false fact1573) (dec_false fact1576) (dec_false fact1577) (dec_true fact1578) (dec_true fact1579) (dec_true fact1580) (dec_true fact1581)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1582, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1583, fact1595, fact1597, fact1600, fact1601, fact1596, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1583) (dec_false fact1595) (dec_false fact1597) (dec_false fact1600) (dec_true fact1601) (dec_false fact1596) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_true fact1607) (dec_true fact1608) (dec_true fact1609) (dec_true fact1610) (dec_true fact1611) (dec_false fact1612) (dec_false fact1614) (dec_false fact1615) (dec_true fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1620, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1621, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1621) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_true fact1626) (dec_true fact1627) (dec_true fact1628) (dec_false fact1629) (dec_true fact1630) (dec_true fact1631) (dec_true fact1632) (dec_true fact1633) (dec_true fact1634) (dec_true fact1635) (dec_true fact1636) (dec_true fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_true fact1641) (dec_true fact1642) (dec_true fact1643) (dec_true fact1644)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1645, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652) (dec_true fact1653) (dec_true fact1654) (dec_true fact1655) (dec_true fact1656) (dec_true fact1657) (dec_true fact1658) (dec_true fact1659) (dec_true fact1660) (dec_true fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_true fact1665) (dec_true fact1666) (dec_true fact1667) (dec_true fact1668)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1669, realises1098⟩
-- 10000000000100000000001: sum(closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov))), duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1197 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1197 : Core.studyRow ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4196353 : Nat).testBit i.val) :=
  Core.mk_realises 4196353 (dec_true fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_true fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_true fact1692)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1693, realises1197⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
