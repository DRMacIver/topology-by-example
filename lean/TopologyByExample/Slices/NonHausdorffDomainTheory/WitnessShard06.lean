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
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp19 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp23 := (OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp26 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp31 := (TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp33 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp34 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp36 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp37 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp38 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))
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
  propLogic56 _ _ _ Shared03.fact302 Shared03.fact523 («conditional_rule.sum-t-d» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp10)) :=
  propLogic34 _ _ _ Shared03.fact502 («conditional_rule.sum-t1» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic29 _ _ _ Shared03.fact317 («conditional_rule.sum-kc-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp10)) :=
  propLogic29 _ _ _ Shared03.fact321 («conditional_rule.sum-t2» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp10) :=
  propLogic56 _ _ _ Shared03.fact314 Shared03.fact493 («conditional_rule.sum-d-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic56 _ _ _ Shared03.fact322 Shared03.fact526 («conditional_rule.sum-well-filtered» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic34 _ _ _ Shared03.fact522 («conditional_rule.sum-sober» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic29 _ _ _ Shared03.fact298 («conditional_rule.sum-alexandrov» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic29 _ _ _ Shared03.fact318 («conditional_rule.sum-scott» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic29 _ _ _ Shared03.fact297 («conditional_rule.sum-b-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic29 _ _ _ Shared03.fact303 («conditional_rule.sum-c-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic34 _ _ _ Shared03.fact490 («conditional_rule.sum-core-compact» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(CompactSpace (sp10)) :=
  propLogic29 _ _ _ Shared03.fact307 («conditional_rule.sum-compact» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic34 _ _ _ Shared03.fact505 («conditional_rule.sum-locally-compact» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(PrespectralSpace (sp10)) :=
  propLogic29 _ _ _ Shared03.fact296 («conditional_rule.sum-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic29 _ _ _ Shared03.fact304 («conditional_rule.sum-coherent» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic29 _ _ _ Shared03.fact315 («conditional_rule.sum-noetherian» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic29 _ _ _ Shared03.fact323 («conditional_rule.sum-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(Finite (sp10)) :=
  propLogic29 _ _ _ Shared03.fact316 («conditional_rule.sum-finite» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Countable (sp10)) :=
  propLogic29 _ _ _ Shared03.fact313 («conditional_rule.sum-countable» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(FirstCountableTopology (sp10)) :=
  propLogic34 _ _ _ Shared03.fact499 («conditional_rule.sum-first-countable» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(SecondCountableTopology (sp10)) :=
  propLogic34 _ _ _ Shared03.fact521 («conditional_rule.sum-second-countable» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(BaireSpace (sp10)) :=
  propLogic34 _ _ _ Shared03.fact474 («conditional_rule.sum-baire» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : T0Space (sp10) :=
  propLogic56 _ _ _ Shared03.fact320 Shared03.fact524 («conditional_rule.sum-t0» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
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
  propLogic57 _ _ _ Shared03.fact317 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact27 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic37 _ _ _ fact26 («conditional_rule.sum-kc-space» (X := (sp70)) (Y := (sp53)))
private theorem fact28 : ¬(T2Space (sp53)) :=
  have _h61 : Nonempty (sp71) := condition24
  have _h62 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic29 _ _ _ Shared03.fact321 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact29 : ¬(T2Space (sp23)) :=
  propLogic37 _ _ _ fact28 («conditional_rule.sum-t2» (X := (sp70)) (Y := (sp53)))
private theorem fact30 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  have _h67 : Nonempty (sp71) := condition24
  have _h68 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic55 _ _ _ _ _ Shared03.fact1016 («conditional_rule.product-well-filtered-transfers» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic37 _ _ _ fact30 («conditional_rule.sum-well-filtered» (X := (sp70)) (Y := (sp53)))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  have _h73 : Nonempty (sp71) := condition24
  have _h74 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic34 _ _ _ Shared03.fact1017 («conditional_rule.product-sober» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact33 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic37 _ _ _ fact32 («conditional_rule.sum-sober» (X := (sp70)) (Y := (sp53)))
private theorem fact34 : ¬(LocallyPathConnectedSpace (sp70)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact35 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp70)))
private theorem fact36 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic39 _ _ _ fact35 («conditional_rule.sum-alexandrov» (X := (sp70)) (Y := (sp53)))
private theorem fact37 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic7 _ _ _ Shared02.fact1063 fact35 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp70)))
private theorem fact38 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic39 _ _ _ fact37 («conditional_rule.sum-scott» (X := (sp70)) (Y := (sp53)))
private theorem fact39 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact40 : TopologyByExample.KCSpace (sp70) :=
  propLogic113 _ _ _ _ _ _ _ _ _ _ Shared02.fact1047 fact39 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact41 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact42 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact43 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact44 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact45 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic25 _ _ _ fact42 fact44 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact46 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic16 _ _ fact45 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact47 : ¬(PrespectralSpace (sp70)) :=
  propLogic5 _ _ _ fact40 fact46 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp70)))
private theorem fact48 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp70)))
private theorem fact49 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic39 _ _ _ fact48 («conditional_rule.sum-b-space» (X := (sp70)) (Y := (sp53)))
private theorem fact50 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic7 _ _ _ Shared02.fact1063 fact35 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp70)))
private theorem fact51 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic39 _ _ _ fact50 («conditional_rule.sum-c-space» (X := (sp70)) (Y := (sp53)))
private theorem fact52 : ¬(CompactSpace (sp53)) :=
  have _h107 : Nonempty (sp71) := condition24
  have _h108 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic29 _ _ _ Shared03.fact307 («conditional_rule.product-compact» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact53 : ¬(CompactSpace (sp23)) :=
  propLogic37 _ _ _ fact52 («conditional_rule.sum-compact» (X := (sp70)) (Y := (sp53)))
private theorem fact54 : TopologyByExample.SoberSpace (sp70) :=
  propLogic83 _ _ _ _ _ _ _ _ _ _ Shared02.fact1047 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact55 : LocallyCompactSpace (sp70) :=
  propLogic46 _ _ _ fact54 Shared02.fact1053 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp70)))
private theorem fact56 : LocallyCompactSpace (sp53) :=
  propLogic6 _ _ _ Shared03.fact310 Shared03.fact171 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact57 : LocallyCompactSpace (sp23) :=
  propLogic72 _ _ _ fact55 fact56 («conditional_rule.sum-locally-compact» (X := (sp70)) (Y := (sp53)))
private theorem fact58 : ¬(PrespectralSpace (sp23)) :=
  propLogic39 _ _ _ fact47 («conditional_rule.sum-compact-open-basis» (X := (sp70)) (Y := (sp53)))
private theorem fact59 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h123 : Nonempty (sp71) := condition24
  have _h124 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic60 _ _ _ _ _ Shared03.fact304 («conditional_rule.product-coherent-transfers» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact60 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic37 _ _ _ fact59 («conditional_rule.sum-coherent» (X := (sp70)) (Y := (sp53)))
private theorem fact61 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact62 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact61 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact63 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic18 _ _ fact62 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic16 _ _ fact63 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact65 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic39 _ _ _ fact64 («conditional_rule.sum-noetherian» (X := (sp70)) (Y := (sp53)))
private theorem fact66 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic39 _ _ _ fact46 («conditional_rule.sum-zero-dimensional» (X := (sp70)) (Y := (sp53)))
private theorem fact67 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic18 _ _ fact62 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact68 : ¬(Finite (sp70)) :=
  propLogic15 _ _ fact67 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact69 : ¬(Finite (sp23)) :=
  propLogic39 _ _ _ fact68 («conditional_rule.sum-finite» (X := (sp70)) (Y := (sp53)))
private theorem fact70 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact71 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic18 _ _ fact70 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact72 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact73 : ¬(Countable (sp70)) :=
  propLogic15 _ _ fact72 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact74 : ¬(Countable (sp23)) :=
  propLogic39 _ _ _ fact73 («conditional_rule.sum-countable» (X := (sp70)) (Y := (sp53)))
private theorem fact75 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact76 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact77 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic66 _ _ _ fact75 fact76 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact78 : ¬(FirstCountableTopology (sp70)) :=
  propLogic123 _ _ _ Shared02.fact1061 fact77 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact79 : ¬(FirstCountableTopology (sp23)) :=
  propLogic39 _ _ _ fact78 («conditional_rule.sum-first-countable» (X := (sp70)) (Y := (sp53)))
private theorem fact80 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact81 : ¬(SecondCountableTopology (sp70)) :=
  propLogic16 _ _ fact80 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact82 : ¬(SecondCountableTopology (sp23)) :=
  propLogic39 _ _ _ fact81 («conditional_rule.sum-second-countable» (X := (sp70)) (Y := (sp53)))
private theorem fact83 : ¬(BaireSpace (sp53)) :=
  have _h165 : Nonempty (sp71) := condition24
  have _h166 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic59 _ _ _ _ _ _ _ Shared03.fact804 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact84 : ¬(BaireSpace (sp23)) :=
  propLogic37 _ _ _ fact83 («conditional_rule.sum-baire» (X := (sp70)) (Y := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h172 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h172
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h171 : Nonempty (sp71) := condition24
  have _h173 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic68 _ _ _ Shared03.fact16 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact87 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic30 _ _ _ fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact88 : ¬(T2Space (sp45)) :=
  have _h178 : Nonempty (sp71) := condition24
  have _h179 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic37 _ _ _ Shared03.fact23 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact89 : ¬(T2Space (sp19)) :=
  propLogic30 _ _ _ fact88 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact90 : LocallyCompactSpace (sp45) :=
  propLogic40 _ _ _ Shared03.fact310 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact91 : LocallyCompactSpace (sp19) :=
  propLogic32 _ _ _ Shared03.fact1054 fact90 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact92 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h188 : Nonempty (sp71) := condition24
  have _h189 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic37 _ _ _ Shared03.fact25 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact93 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic30 _ _ _ fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact94 : ¬(BaireSpace (sp45)) :=
  have _h194 : Nonempty (sp71) := condition24
  have _h195 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic67 _ _ _ _ _ _ _ Shared03.fact4 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact95 : ¬(BaireSpace (sp19)) :=
  propLogic30 _ _ _ fact94 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact96 : TopologyByExample.TDSpace (sp45) :=
  propLogic40 _ _ _ Shared03.fact302 Shared03.fact21 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact97 : T1Space (sp45) :=
  propLogic40 _ _ _ Shared03.fact301 Shared03.fact12 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact98 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact99 : T1Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact100 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact101 : TopologyByExample.TDSpace (sp65) :=
  propLogic56 _ _ _ Shared02.fact42 fact100 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact102 : T1Space (sp65) :=
  propLogic56 _ _ _ Shared02.fact41 fact99 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact103 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact104 : TopologyByExample.KCSpace (sp65) :=
  propLogic56 _ _ _ Shared02.fact27 fact103 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact105 : T2Space (sp65) :=
  propLogic56 _ _ _ Shared02.fact26 fact98 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact106 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact107 : TopologyByExample.DSpace (sp65) :=
  propLogic56 _ _ _ Shared02.fact38 fact106 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact108 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact109 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic56 _ _ _ Shared02.fact37 fact108 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact110 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact111 : TopologyByExample.SoberSpace (sp65) :=
  propLogic56 _ _ _ Shared02.fact35 fact110 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact112 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic29 _ _ _ Shared02.fact16 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact113 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact43 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact114 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact20 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact115 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact19 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact116 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact36 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact117 : ¬(CompactSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact32 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact118 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact33 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact119 : ¬(PrespectralSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact34 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact120 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact121 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic56 _ _ _ Shared02.fact28 fact120 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact122 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact123 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact124 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact125 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact124 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact126 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic18 _ _ fact125 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact127 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic34 _ _ _ fact126 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact128 : ¬(Finite (sp65)) :=
  propLogic29 _ _ _ Shared02.fact39 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact129 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact130 : Countable (sp65) :=
  propLogic56 _ _ _ Shared02.fact17 fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact131 : ¬(FirstCountableTopology (sp65)) :=
  propLogic29 _ _ _ Shared02.fact15 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact132 : ¬(SecondCountableTopology (sp65)) :=
  propLogic29 _ _ _ Shared02.fact18 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact133 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact134 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic52 _ _ _ _ fact129 fact99 fact133 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition135 : Nonempty TopologyByExample.KirchSpace := by
  have h270 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h270
private theorem fact136 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h271 : Nonempty TopologyByExample.KirchSpace := condition135
  propLogic2 _ _ fact134 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact137 : ¬(BaireSpace (sp65)) :=
  propLogic34 _ _ _ fact136 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact138 : T0Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact139 : T0Space (sp65) :=
  propLogic56 _ _ _ Shared02.fact24 fact138 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact140 : TopologyByExample.TDSpace (sp36) :=
  propLogic32 _ _ _ Shared03.fact343 Shared01.fact792 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact141 : ¬(T1Space (sp36)) :=
  propLogic30 _ _ _ Shared01.fact795 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact142 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic30 _ _ _ Shared01.fact783 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact143 : ¬(T2Space (sp36)) :=
  propLogic30 _ _ _ Shared01.fact796 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact144 : TopologyByExample.DSpace (sp36) :=
  propLogic32 _ _ _ Shared03.fact352 Shared01.fact779 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact145 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic30 _ _ _ Shared01.fact797 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact146 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic30 _ _ _ Shared01.fact790 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact147 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic27 _ _ _ Shared03.fact330 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact148 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact356 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact149 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact337 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact150 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact344 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact151 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic32 _ _ _ Shared03.fact348 Shared01.fact776 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact152 : ¬(CompactSpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact346 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact153 : LocallyCompactSpace (sp36) :=
  propLogic32 _ _ _ Shared03.fact347 Shared01.fact784 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact154 : ¬(PrespectralSpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact336 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact155 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic30 _ _ _ Shared01.fact773 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact156 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact355 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact157 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact335 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact158 : ¬(Finite (sp36)) :=
  propLogic27 _ _ _ Shared03.fact353 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact159 : ¬(Countable (sp36)) :=
  propLogic27 _ _ _ Shared03.fact351 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact160 : FirstCountableTopology (sp36) :=
  propLogic32 _ _ _ Shared03.fact354 Shared01.fact782 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact161 : ¬(SecondCountableTopology (sp36)) :=
  propLogic27 _ _ _ Shared03.fact357 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact162 : ¬(BaireSpace (sp36)) :=
  propLogic30 _ _ _ Shared01.fact771 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact163 : T0Space (sp36) :=
  propLogic32 _ _ _ Shared03.fact359 Shared01.fact793 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact164 : TopologyByExample.TDSpace (sp40) :=
  propLogic32 _ _ _ Shared03.fact343 Shared03.fact757 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact165 : T1Space (sp40) :=
  propLogic32 _ _ _ Shared03.fact326 Shared03.fact759 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact166 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic30 _ _ _ Shared03.fact750 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact167 : ¬(T2Space (sp40)) :=
  propLogic30 _ _ _ Shared03.fact760 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact168 : TopologyByExample.DSpace (sp40) :=
  propLogic32 _ _ _ Shared03.fact352 Shared03.fact747 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact169 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic30 _ _ _ Shared03.fact761 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact170 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic30 _ _ _ Shared03.fact755 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact171 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic27 _ _ _ Shared03.fact330 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact172 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact356 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact173 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact337 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact174 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact344 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact175 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic32 _ _ _ Shared03.fact348 Shared03.fact745 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact176 : ¬(CompactSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact346 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact177 : LocallyCompactSpace (sp40) :=
  propLogic32 _ _ _ Shared03.fact347 Shared03.fact751 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact178 : ¬(PrespectralSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact336 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact179 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic30 _ _ _ Shared03.fact738 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact180 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact355 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact181 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact335 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact182 : ¬(Finite (sp40)) :=
  propLogic27 _ _ _ Shared03.fact353 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact183 : ¬(Countable (sp40)) :=
  propLogic27 _ _ _ Shared03.fact351 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact184 : FirstCountableTopology (sp40) :=
  propLogic32 _ _ _ Shared03.fact354 Shared03.fact749 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact185 : ¬(SecondCountableTopology (sp40)) :=
  propLogic27 _ _ _ Shared03.fact357 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact186 : ¬(BaireSpace (sp40)) :=
  propLogic30 _ _ _ Shared03.fact736 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact187 : T0Space (sp40) :=
  propLogic32 _ _ _ Shared03.fact359 Shared03.fact758 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact188 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic30 _ _ _ Shared03.fact635 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact189 : ¬(T1Space (sp44)) :=
  propLogic30 _ _ _ Shared01.fact762 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact190 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic30 _ _ _ Shared01.fact754 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact191 : ¬(T2Space (sp44)) :=
  propLogic30 _ _ _ Shared01.fact764 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact192 : TopologyByExample.DSpace (sp44) :=
  propLogic32 _ _ _ Shared03.fact352 Shared03.fact610 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact193 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic30 _ _ _ Shared03.fact642 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact194 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic30 _ _ _ Shared03.fact632 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact195 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic27 _ _ _ Shared03.fact330 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact196 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact356 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact197 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact337 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact198 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact344 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact199 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic32 _ _ _ Shared03.fact348 Shared01.fact745 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact200 : ¬(CompactSpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact346 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact201 : LocallyCompactSpace (sp44) :=
  propLogic32 _ _ _ Shared03.fact347 Shared01.fact755 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact202 : ¬(PrespectralSpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact336 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact203 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic32 _ _ _ Shared03.fact345 Shared03.fact598 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact204 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact355 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact205 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact335 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact206 : ¬(Finite (sp44)) :=
  propLogic27 _ _ _ Shared03.fact353 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact207 : ¬(Countable (sp44)) :=
  propLogic27 _ _ _ Shared03.fact351 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact208 : FirstCountableTopology (sp44) :=
  propLogic32 _ _ _ Shared03.fact354 Shared03.fact617 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact209 : ¬(SecondCountableTopology (sp44)) :=
  propLogic27 _ _ _ Shared03.fact357 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact210 : ¬(BaireSpace (sp44)) :=
  propLogic30 _ _ _ Shared02.fact1244 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact211 : T0Space (sp44) :=
  propLogic32 _ _ _ Shared03.fact359 Shared03.fact639 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact212 : TopologyByExample.TDSpace (sp49) :=
  propLogic56 _ _ _ Shared03.fact343 Shared01.fact459 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact213 : ¬(T1Space (sp49)) :=
  propLogic34 _ _ _ Shared01.fact462 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact214 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic34 _ _ _ Shared01.fact452 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact215 : ¬(T2Space (sp49)) :=
  propLogic34 _ _ _ Shared01.fact463 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact216 : TopologyByExample.DSpace (sp49) :=
  propLogic56 _ _ _ Shared03.fact352 Shared01.fact444 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact217 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic34 _ _ _ Shared01.fact464 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact218 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic34 _ _ _ Shared01.fact458 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact219 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic29 _ _ _ Shared03.fact330 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact220 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact356 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact221 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact337 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact222 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact344 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact223 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic56 _ _ _ Shared03.fact348 Shared01.fact442 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact224 : ¬(CompactSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact346 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact225 : LocallyCompactSpace (sp49) :=
  propLogic56 _ _ _ Shared03.fact347 Shared01.fact453 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact226 : ¬(PrespectralSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact336 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact227 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic56 _ _ _ Shared03.fact345 Shared01.fact437 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact228 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact355 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact229 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact335 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact230 : ¬(Finite (sp49)) :=
  propLogic29 _ _ _ Shared03.fact353 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact231 : ¬(Countable (sp49)) :=
  propLogic29 _ _ _ Shared03.fact351 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact232 : FirstCountableTopology (sp49) :=
  propLogic56 _ _ _ Shared03.fact354 Shared01.fact451 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact233 : ¬(SecondCountableTopology (sp49)) :=
  propLogic29 _ _ _ Shared03.fact357 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact234 : ¬(BaireSpace (sp49)) :=
  propLogic34 _ _ _ Shared01.fact433 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact235 : T0Space (sp49) :=
  propLogic56 _ _ _ Shared03.fact359 Shared01.fact461 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact236 : TopologyByExample.TDSpace (sp69) :=
  propLogic72 _ _ _ Shared03.fact343 Shared03.fact756 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact237 : T1Space (sp69) :=
  propLogic72 _ _ _ Shared03.fact326 Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact238 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic37 _ _ _ Shared02.fact270 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact239 : ¬(T2Space (sp69)) :=
  propLogic37 _ _ _ Shared02.fact274 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact240 : TopologyByExample.DSpace (sp69) :=
  propLogic72 _ _ _ Shared03.fact352 Shared03.fact609 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact241 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact629 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact242 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact630 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact243 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic37 _ _ _ Shared03.fact766 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact244 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact784 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact245 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact769 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact246 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact768 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact247 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic72 _ _ _ Shared03.fact348 Shared03.fact744 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact248 : ¬(CompactSpace (sp69)) :=
  propLogic39 _ _ _ Shared03.fact346 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact249 : LocallyCompactSpace (sp69) :=
  propLogic72 _ _ _ Shared03.fact347 Shared03.fact743 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact250 : ¬(PrespectralSpace (sp69)) :=
  propLogic39 _ _ _ Shared03.fact336 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact251 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic72 _ _ _ Shared03.fact345 Shared02.fact253 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact252 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic39 _ _ _ Shared03.fact355 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact253 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic37 _ _ _ Shared02.fact276 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact254 : ¬(Finite (sp69)) :=
  propLogic37 _ _ _ Shared02.fact267 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact255 : ¬(Countable (sp69)) :=
  propLogic39 _ _ _ Shared03.fact351 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact256 : FirstCountableTopology (sp69) :=
  propLogic72 _ _ _ Shared03.fact354 Shared03.fact616 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact257 : ¬(SecondCountableTopology (sp69)) :=
  propLogic39 _ _ _ Shared03.fact357 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact258 : ¬(BaireSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact735 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact259 : T0Space (sp69) :=
  propLogic72 _ _ _ Shared03.fact359 Shared03.fact638 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact260 : TopologyByExample.TDSpace (sp50) :=
  propLogic33 _ _ fact236 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition261 : Nonempty TopologyByExample.LongRay := by
  have h522 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition262 : Nonempty (sp69) := by
  have h523 : Nonempty TopologyByExample.LongRay := condition261
  let : Nonempty TopologyByExample.LongRay := h523
  have h521 : Nonempty (sp69) := inferInstance
  exact h521
private theorem fact263 : ¬(T1Space (sp50)) :=
  have _h524 : Nonempty (sp69) := condition262
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact264 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h527 : Nonempty (sp69) := condition262
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact265 : ¬(T2Space (sp50)) :=
  have _h530 : Nonempty (sp69) := condition262
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact266 : TopologyByExample.DSpace (sp50) :=
  propLogic33 _ _ fact240 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact267 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic31 _ _ fact241 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact268 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic31 _ _ fact242 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact269 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic31 _ _ fact243 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact270 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic31 _ _ fact244 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact271 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic31 _ _ fact245 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact272 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic31 _ _ fact246 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact273 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic33 _ _ fact247 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact274 : CompactSpace (sp50) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact275 : LocallyCompactSpace (sp50) :=
  propLogic33 _ _ fact249 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact276 : ¬(PrespectralSpace (sp50)) :=
  propLogic31 _ _ fact250 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact277 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic33 _ _ fact251 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact278 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic31 _ _ fact252 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact279 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h559 : Nonempty (sp69) := condition262
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact280 : ¬(Finite (sp50)) :=
  propLogic31 _ _ fact254 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact281 : ¬(Countable (sp50)) :=
  propLogic31 _ _ fact255 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact282 : FirstCountableTopology (sp50) :=
  propLogic33 _ _ fact256 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact283 : ¬(SecondCountableTopology (sp50)) :=
  propLogic31 _ _ fact257 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact284 : ¬(BaireSpace (sp50)) :=
  propLogic31 _ _ fact258 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact285 : T0Space (sp50) :=
  propLogic33 _ _ fact259 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact286 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h574 : Nonempty (sp71) := condition24
  have _h575 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic29 _ _ _ Shared03.fact298 («conditional_rule.product-alexandrov» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact287 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h578 : Nonempty (sp71) := condition24
  have _h579 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic35 _ _ _ _ _ Shared03.fact318 («conditional_rule.product-scott-transfers» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact288 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h582 : Nonempty (sp71) := condition24
  have _h583 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic29 _ _ _ Shared03.fact297 («conditional_rule.product-b-space» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact289 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h586 : Nonempty (sp71) := condition24
  have _h587 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic29 _ _ _ Shared03.fact303 («conditional_rule.product-c-space» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact290 : ¬(PrespectralSpace (sp53)) :=
  have _h590 : Nonempty (sp71) := condition24
  have _h591 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic29 _ _ _ Shared03.fact296 («conditional_rule.product-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact291 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h594 : Nonempty (sp71) := condition24
  have _h595 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic29 _ _ _ Shared03.fact315 («conditional_rule.product-noetherian» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact292 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h598 : Nonempty (sp71) := condition24
  have _h599 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic29 _ _ _ Shared03.fact323 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact293 : ¬(Finite (sp53)) :=
  have _h602 : Nonempty (sp71) := condition24
  have _h603 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic29 _ _ _ Shared03.fact316 («conditional_rule.product-finite» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact294 : ¬(Countable (sp53)) :=
  have _h606 : Nonempty (sp71) := condition24
  have _h607 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic29 _ _ _ Shared03.fact313 («conditional_rule.product-countable» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact295 : FirstCountableTopology (sp71) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact296 : FirstCountableTopology (sp53) :=
  propLogic6 _ _ _ fact295 Shared03.fact781 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact297 : SecondCountableTopology (sp71) :=
  have h614 : Finite Bool := inferInstance
  let : Finite Bool := h614
  have h615 : Countable Bool := (by
    let I := Bool
    let h_finite := h614
    exact (inferInstance))
  let : Countable Bool := h615
  (by
    let I := Bool
    let h_finite := h614
    let h_countable := h615
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact298 : SecondCountableTopology (sp53) :=
  propLogic6 _ _ _ fact297 Shared03.fact786 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact299 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic30 _ _ _ Shared03.fact635 («conditional_rule.sum-t-d» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact300 : ¬(T1Space (sp31)) :=
  propLogic30 _ _ _ Shared01.fact762 («conditional_rule.sum-t1» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact301 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact317 («conditional_rule.sum-kc-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact302 : ¬(T2Space (sp31)) :=
  propLogic27 _ _ _ Shared03.fact321 («conditional_rule.sum-t2» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact303 : TopologyByExample.DSpace (sp31) :=
  propLogic32 _ _ _ Shared03.fact314 Shared03.fact610 («conditional_rule.sum-d-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact304 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic30 _ _ _ Shared03.fact642 («conditional_rule.sum-well-filtered» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact305 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic30 _ _ _ Shared03.fact632 («conditional_rule.sum-sober» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact306 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic27 _ _ _ Shared03.fact298 («conditional_rule.sum-alexandrov» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact307 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact318 («conditional_rule.sum-scott» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact308 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact297 («conditional_rule.sum-b-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact309 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact303 («conditional_rule.sum-c-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact310 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic32 _ _ _ Shared03.fact311 Shared01.fact745 («conditional_rule.sum-core-compact» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact311 : ¬(CompactSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact307 («conditional_rule.sum-compact» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact312 : LocallyCompactSpace (sp31) :=
  propLogic32 _ _ _ Shared03.fact310 Shared01.fact755 («conditional_rule.sum-locally-compact» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact313 : ¬(PrespectralSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact296 («conditional_rule.sum-compact-open-basis» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact314 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact304 («conditional_rule.sum-coherent» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact315 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact315 («conditional_rule.sum-noetherian» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact316 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact323 («conditional_rule.sum-zero-dimensional» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact317 : ¬(Finite (sp31)) :=
  propLogic27 _ _ _ Shared03.fact316 («conditional_rule.sum-finite» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact318 : ¬(Countable (sp31)) :=
  propLogic27 _ _ _ Shared03.fact313 («conditional_rule.sum-countable» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact319 : FirstCountableTopology (sp31) :=
  propLogic32 _ _ _ fact295 Shared03.fact617 («conditional_rule.sum-first-countable» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact320 : SecondCountableTopology (sp31) :=
  propLogic32 _ _ _ fact297 Shared03.fact626 («conditional_rule.sum-second-countable» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact321 : ¬(BaireSpace (sp31)) :=
  propLogic30 _ _ _ Shared02.fact1244 («conditional_rule.sum-baire» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact322 : T0Space (sp31) :=
  propLogic32 _ _ _ Shared03.fact320 Shared03.fact639 («conditional_rule.sum-t0» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact323 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic27 _ _ _ Shared03.fact213 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact324 : ¬(T1Space (sp5)) :=
  propLogic27 _ _ _ Shared03.fact411 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact325 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic27 _ _ _ Shared03.fact409 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact326 : ¬(T2Space (sp5)) :=
  propLogic27 _ _ _ Shared03.fact412 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact327 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic30 _ _ _ Shared00.fact765 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact328 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic30 _ _ _ fact327 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact329 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic30 _ _ _ Shared00.fact784 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact330 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic30 _ _ _ fact329 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact331 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic30 _ _ _ Shared00.fact778 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact332 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic30 _ _ _ fact331 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact333 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic27 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact334 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic30 _ _ _ Shared00.fact773 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact335 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic30 _ _ _ fact334 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact336 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic30 _ _ _ Shared00.fact754 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact337 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic30 _ _ _ fact336 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact338 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic30 _ _ _ Shared00.fact757 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact339 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic30 _ _ _ fact338 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact340 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic32 _ _ _ Shared03.fact1082 Shared00.fact763 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact341 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic32 _ _ _ Shared03.fact168 fact340 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact342 : ¬(CompactSpace (sp26)) :=
  propLogic27 _ _ _ Shared03.fact1078 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact343 : ¬(CompactSpace (sp5)) :=
  propLogic30 _ _ _ fact342 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact344 : LocallyCompactSpace (sp26) :=
  propLogic32 _ _ _ Shared03.fact1081 Shared00.fact771 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact345 : LocallyCompactSpace (sp5) :=
  propLogic32 _ _ _ Shared03.fact167 fact344 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact346 : PrespectralSpace (sp26) :=
  propLogic32 _ _ _ Shared02.fact1004 Shared00.fact762 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact347 : PrespectralSpace (sp5) :=
  propLogic32 _ _ _ Shared03.fact405 fact346 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact348 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic30 _ _ _ Shared00.fact758 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact349 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic30 _ _ _ fact348 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact350 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic27 _ _ _ Shared03.fact1089 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact351 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic30 _ _ _ fact350 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact352 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic27 _ _ _ Shared03.fact414 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact353 : ¬(Finite (sp5)) :=
  propLogic27 _ _ _ Shared03.fact406 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact354 : ¬(Countable (sp26)) :=
  propLogic30 _ _ _ Shared00.fact764 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact355 : ¬(Countable (sp5)) :=
  propLogic30 _ _ _ fact354 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact356 : FirstCountableTopology (sp26) :=
  propLogic32 _ _ _ Shared02.fact1014 Shared00.fact768 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact357 : FirstCountableTopology (sp5) :=
  propLogic32 _ _ _ Shared03.fact408 fact356 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact358 : SecondCountableTopology (sp26) :=
  propLogic32 _ _ _ Shared02.fact1030 Shared00.fact775 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact359 : SecondCountableTopology (sp5) :=
  propLogic32 _ _ _ Shared03.fact407 fact358 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact360 : ¬(BaireSpace (sp26)) :=
  propLogic30 _ _ _ Shared00.fact756 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact361 : ¬(BaireSpace (sp5)) :=
  propLogic30 _ _ _ fact360 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact362 : T0Space (sp26) :=
  propLogic32 _ _ _ Shared03.fact1095 Shared00.fact780 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact363 : T0Space (sp5) :=
  propLogic32 _ _ _ Shared03.fact219 fact362 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact364 : TopologyByExample.TDSpace (sp26) :=
  propLogic32 _ _ _ Shared01.fact343 Shared00.fact779 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact365 : ¬(T1Space (sp26)) :=
  propLogic27 _ _ _ Shared02.fact1038 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact366 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic27 _ _ _ Shared02.fact1020 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact367 : ¬(T2Space (sp26)) :=
  propLogic27 _ _ _ Shared02.fact1043 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact368 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic30 _ _ _ Shared00.fact753 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact369 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic27 _ _ _ Shared02.fact1019 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact370 : ¬(Finite (sp26)) :=
  propLogic27 _ _ _ Shared02.fact1012 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact371 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic29 _ _ _ Shared03.fact635 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact372 : ¬(T1Space (sp8)) :=
  propLogic29 _ _ _ Shared01.fact762 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact373 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic29 _ _ _ Shared01.fact754 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact374 : ¬(T2Space (sp8)) :=
  propLogic29 _ _ _ Shared01.fact764 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact375 : TopologyByExample.DSpace (sp52) :=
  propLogic40 _ _ _ Shared02.fact1026 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact376 : TopologyByExample.DSpace (sp8) :=
  propLogic56 _ _ _ Shared03.fact610 fact375 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact377 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic29 _ _ _ Shared03.fact642 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact378 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic29 _ _ _ Shared03.fact632 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact379 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic29 _ _ _ Shared02.fact1240 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact380 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic29 _ _ _ Shared02.fact1291 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact381 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic29 _ _ _ Shared02.fact1242 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact382 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic29 _ _ _ Shared02.fact1246 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact383 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic40 _ _ _ Shared03.fact1082 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact384 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic56 _ _ _ Shared01.fact745 fact383 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition385 : Nonempty TopologyByExample.KhalimskyLine := by
  have h791 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h791
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition386 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h793 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h793
private theorem fact387 : ¬(CompactSpace (sp52)) :=
  have _h792 : Nonempty TopologyByExample.KhalimskyLine := condition385
  have _h794 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition386
  propLogic39 _ _ _ Shared03.fact1078 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact388 : ¬(CompactSpace (sp8)) :=
  propLogic34 _ _ _ fact387 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact389 : LocallyCompactSpace (sp52) :=
  propLogic40 _ _ _ Shared03.fact1081 Shared03.fact33 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact390 : LocallyCompactSpace (sp8) :=
  propLogic56 _ _ _ Shared01.fact755 fact389 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact391 : PrespectralSpace (sp52) :=
  propLogic40 _ _ _ Shared02.fact1004 Shared03.fact32 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact392 : PrespectralSpace (sp8) :=
  propLogic56 _ _ _ Shared01.fact744 fact391 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact393 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h807 : Nonempty TopologyByExample.KhalimskyLine := condition385
  have _h808 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition386
  propLogic90 _ _ _ _ _ Shared03.fact37 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact394 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic34 _ _ _ fact393 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact395 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h813 : Nonempty TopologyByExample.KhalimskyLine := condition385
  have _h814 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition386
  propLogic37 _ _ _ Shared03.fact46 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact396 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic34 _ _ _ fact395 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact397 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic29 _ _ _ Shared01.fact768 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact398 : ¬(Finite (sp8)) :=
  propLogic29 _ _ _ Shared02.fact1279 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact399 : ¬(Countable (sp52)) :=
  have _h823 : Nonempty TopologyByExample.KhalimskyLine := condition385
  have _h824 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition386
  propLogic37 _ _ _ Shared03.fact40 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact400 : ¬(Countable (sp8)) :=
  propLogic34 _ _ _ fact399 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact401 : FirstCountableTopology (sp52) :=
  propLogic40 _ _ _ Shared02.fact1014 Shared03.fact44 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact402 : FirstCountableTopology (sp8) :=
  propLogic56 _ _ _ Shared03.fact617 fact401 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact403 : SecondCountableTopology (sp52) :=
  propLogic40 _ _ _ Shared02.fact1030 Shared03.fact43 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact404 : SecondCountableTopology (sp8) :=
  propLogic56 _ _ _ Shared03.fact626 fact403 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact405 : ¬(BaireSpace (sp8)) :=
  propLogic29 _ _ _ Shared02.fact1244 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact406 : T0Space (sp52) :=
  propLogic40 _ _ _ Shared03.fact1095 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact407 : T0Space (sp8) :=
  propLogic56 _ _ _ Shared03.fact639 fact406 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact408 : TopologyByExample.TDSpace (sp34) :=
  propLogic32 _ _ _ Shared01.fact343 Shared03.fact757 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact409 : ¬(T1Space (sp34)) :=
  propLogic27 _ _ _ Shared02.fact1038 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact410 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic27 _ _ _ Shared02.fact1020 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact411 : ¬(T2Space (sp34)) :=
  propLogic27 _ _ _ Shared02.fact1043 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact412 : TopologyByExample.DSpace (sp34) :=
  propLogic32 _ _ _ Shared02.fact1026 Shared03.fact747 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact413 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic30 _ _ _ Shared03.fact761 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact414 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic30 _ _ _ Shared03.fact755 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact415 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic30 _ _ _ Shared03.fact730 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact416 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic30 _ _ _ Shared03.fact753 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact417 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic30 _ _ _ Shared03.fact731 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact418 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic30 _ _ _ Shared03.fact737 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact419 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic32 _ _ _ Shared03.fact1082 Shared03.fact745 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact420 : ¬(CompactSpace (sp34)) :=
  propLogic27 _ _ _ Shared03.fact1078 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact421 : LocallyCompactSpace (sp34) :=
  propLogic32 _ _ _ Shared03.fact1081 Shared03.fact751 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact422 : PrespectralSpace (sp34) :=
  propLogic32 _ _ _ Shared02.fact1004 Shared03.fact742 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact423 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic30 _ _ _ Shared03.fact738 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact424 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic27 _ _ _ Shared03.fact1089 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact425 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic27 _ _ _ Shared02.fact1019 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact426 : ¬(Finite (sp34)) :=
  propLogic27 _ _ _ Shared02.fact1012 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact427 : ¬(Countable (sp34)) :=
  propLogic30 _ _ _ Shared03.fact746 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact428 : FirstCountableTopology (sp34) :=
  propLogic32 _ _ _ Shared02.fact1014 Shared03.fact749 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact429 : SecondCountableTopology (sp34) :=
  propLogic32 _ _ _ Shared02.fact1030 Shared03.fact754 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact430 : ¬(BaireSpace (sp34)) :=
  propLogic30 _ _ _ Shared03.fact736 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact431 : T0Space (sp34) :=
  propLogic32 _ _ _ Shared03.fact1095 Shared03.fact758 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact432 : TopologyByExample.TDSpace (sp63) :=
  propLogic56 _ _ _ Shared03.fact291 Shared03.fact789 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact433 : ¬(T1Space (sp63)) :=
  propLogic34 _ _ _ Shared03.fact837 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact434 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic34 _ _ _ Shared03.fact1010 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact435 : ¬(T2Space (sp63)) :=
  propLogic34 _ _ _ Shared03.fact1023 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact436 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic34 _ _ _ Shared03.fact183 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact437 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic34 _ _ _ Shared03.fact1016 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact438 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic34 _ _ _ Shared03.fact1017 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact439 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic29 _ _ _ Shared03.fact264 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact440 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic29 _ _ _ Shared03.fact292 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact441 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic29 _ _ _ Shared03.fact270 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact442 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic29 _ _ _ Shared03.fact269 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact443 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic29 _ _ _ Shared03.fact281 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact444 : ¬(CompactSpace (sp63)) :=
  propLogic29 _ _ _ Shared03.fact276 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact445 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic29 _ _ _ Shared03.fact268 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact446 : ¬(PrespectralSpace (sp63)) :=
  propLogic29 _ _ _ Shared03.fact277 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact447 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic56 _ _ _ Shared03.fact273 Shared02.fact353 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact448 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic29 _ _ _ Shared03.fact290 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact449 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic29 _ _ _ Shared03.fact295 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact450 : ¬(Finite (sp63)) :=
  propLogic29 _ _ _ Shared03.fact287 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact451 : ¬(Countable (sp63)) :=
  propLogic29 _ _ _ Shared03.fact284 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact452 : FirstCountableTopology (sp63) :=
  propLogic56 _ _ _ Shared03.fact289 Shared03.fact781 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact453 : SecondCountableTopology (sp63) :=
  propLogic56 _ _ _ Shared03.fact288 Shared03.fact786 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact454 : ¬(BaireSpace (sp63)) :=
  propLogic34 _ _ _ Shared03.fact804 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact455 : T0Space (sp63) :=
  propLogic56 _ _ _ Shared03.fact293 Shared03.fact221 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact456 : ¬(T1Space (sp42)) :=
  propLogic30 _ _ _ Shared01.fact762 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact457 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic30 _ _ _ Shared01.fact754 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact458 : ¬(T2Space (sp42)) :=
  propLogic30 _ _ _ Shared01.fact764 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact459 : ¬(CompactSpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact276 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact460 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact295 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact461 : ¬(BaireSpace (sp42)) :=
  propLogic30 _ _ _ Shared02.fact1244 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact462 : TopologyByExample.TDSpace (sp38) :=
  propLogic33 _ _ fact432 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition463 : Nonempty (sp63) := by
  have h953 : Nonempty TopologyByExample.NatUpperSpace := condition25
  let : Nonempty TopologyByExample.NatUpperSpace := h953
  have h952 : Nonempty (sp63) := inferInstance
  exact h952
private theorem fact464 : ¬(T1Space (sp38)) :=
  have _h954 : Nonempty (sp63) := condition463
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact465 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h957 : Nonempty (sp63) := condition463
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact466 : ¬(T2Space (sp38)) :=
  have _h960 : Nonempty (sp63) := condition463
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact467 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic31 _ _ fact436 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact468 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic31 _ _ fact437 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact469 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic31 _ _ fact438 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact470 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic31 _ _ fact439 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact471 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic31 _ _ fact440 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact472 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic31 _ _ fact441 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact473 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic31 _ _ fact442 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact474 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic31 _ _ fact443 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact475 : CompactSpace (sp38) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact476 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic31 _ _ fact445 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact477 : ¬(PrespectralSpace (sp38)) :=
  propLogic31 _ _ fact446 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact478 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic33 _ _ fact447 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact479 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic31 _ _ fact448 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact480 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h989 : Nonempty (sp63) := condition463
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact481 : ¬(Finite (sp38)) :=
  propLogic31 _ _ fact450 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact482 : ¬(Countable (sp38)) :=
  propLogic31 _ _ fact451 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact483 : FirstCountableTopology (sp38) :=
  propLogic33 _ _ fact452 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact484 : SecondCountableTopology (sp38) :=
  propLogic33 _ _ fact453 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact485 : ¬(BaireSpace (sp38)) :=
  propLogic31 _ _ fact454 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact486 : T0Space (sp38) :=
  propLogic33 _ _ fact455 («conditional_rule.open-extension-t0» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition487 : Nonempty (CofiniteTopology ℕ) := by
  have h1007 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1007
  have h1006 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1007
    exact (inferInstance))
  exact h1006
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition488 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1009 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1009
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition489 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h1008 : Nonempty (CofiniteTopology ℕ) := condition487
  let : Nonempty (CofiniteTopology ℕ) := h1008
  have h1010 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  let : Nonempty TopologyByExample.NatTopScottSpace := h1010
  have h1005 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h1005
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition490 : Nonempty (sp42) := by
  have h1011 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition489
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1011
  have h1004 : Nonempty (sp42) := inferInstance
  exact h1004
private theorem fact491 : ¬(T1Space (sp21)) :=
  have _h1012 : Nonempty (sp42) := condition490
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact492 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1015 : Nonempty (sp42) := condition490
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact493 : ¬(T2Space (sp21)) :=
  have _h1018 : Nonempty (sp42) := condition490
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact494 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1021 : Nonempty (sp42) := condition490
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact495 : ¬(BaireSpace (sp21)) :=
  propLogic31 _ _ fact461 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact496 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact497 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1028 : Nonempty TopologyByExample.KirchSpace := condition135
  propLogic18 _ _ fact133 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact498 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic66 _ _ _ fact496 fact497 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact499 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic3 _ _ _ fact99 fact498 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact500 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ _ fact100 fact499 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact501 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic51 _ _ _ fact98 fact124 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact502 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact501 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact503 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact502 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact504 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact503 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact505 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic26 _ _ _ fact110 fact502 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact506 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact507 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic126 _ _ _ _ fact506 fact98 fact124 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact508 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact507 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact509 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact502 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact510 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic18 _ _ fact508 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact511 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic127 _ _ _ fact133 fact497 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact512 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic3 _ _ _ fact138 fact511 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact513 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic13 _ _ _ fact129 fact506 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact514 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic27 _ _ _ Shared03.fact213 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact515 : ¬(T1Space (sp13)) :=
  propLogic27 _ _ _ Shared03.fact411 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact516 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic27 _ _ _ Shared03.fact409 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact517 : ¬(T2Space (sp13)) :=
  propLogic27 _ _ _ Shared03.fact412 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact518 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic30 _ _ _ Shared03.fact780 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact519 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic30 _ _ _ fact518 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact520 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic30 _ _ _ Shared03.fact792 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact521 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic30 _ _ _ fact520 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact522 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic30 _ _ _ Shared03.fact788 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact523 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic30 _ _ _ fact522 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact524 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic27 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact525 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic30 _ _ _ Shared03.fact785 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact526 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic30 _ _ _ fact525 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact527 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic30 _ _ _ Shared03.fact770 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact528 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic30 _ _ _ fact527 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact529 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic30 _ _ _ Shared03.fact772 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact530 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic30 _ _ _ fact529 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact531 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic32 _ _ _ Shared03.fact1082 Shared03.fact778 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact532 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic32 _ _ _ Shared03.fact168 fact531 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact533 : ¬(CompactSpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact1078 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact534 : ¬(CompactSpace (sp13)) :=
  propLogic30 _ _ _ fact533 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact535 : LocallyCompactSpace (sp41) :=
  propLogic32 _ _ _ Shared03.fact1081 Shared03.fact783 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact536 : LocallyCompactSpace (sp13) :=
  propLogic32 _ _ _ Shared03.fact167 fact535 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact537 : PrespectralSpace (sp41) :=
  propLogic32 _ _ _ Shared02.fact1004 Shared03.fact777 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact538 : PrespectralSpace (sp13) :=
  propLogic32 _ _ _ Shared03.fact405 fact537 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact539 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic32 _ _ _ Shared03.fact1072 Shared03.fact774 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact540 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic32 _ _ _ Shared03.fact404 fact539 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact541 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact1089 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact542 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic30 _ _ _ fact541 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact543 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic27 _ _ _ Shared03.fact414 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact544 : ¬(Finite (sp13)) :=
  propLogic27 _ _ _ Shared03.fact406 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact545 : Countable (sp41) :=
  propLogic32 _ _ _ Shared03.fact1084 Shared03.fact779 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact546 : Countable (sp13) :=
  propLogic32 _ _ _ Shared03.fact177 fact545 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact547 : FirstCountableTopology (sp41) :=
  propLogic32 _ _ _ Shared02.fact1014 Shared03.fact782 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact548 : FirstCountableTopology (sp13) :=
  propLogic32 _ _ _ Shared03.fact408 fact547 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact549 : SecondCountableTopology (sp41) :=
  propLogic32 _ _ _ Shared02.fact1030 Shared03.fact787 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact550 : SecondCountableTopology (sp13) :=
  propLogic32 _ _ _ Shared03.fact407 fact549 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact551 : ¬(BaireSpace (sp41)) :=
  propLogic30 _ _ _ Shared03.fact771 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact552 : ¬(BaireSpace (sp13)) :=
  propLogic30 _ _ _ fact551 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact553 : T0Space (sp41) :=
  propLogic32 _ _ _ Shared03.fact1095 Shared03.fact791 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact554 : T0Space (sp13) :=
  propLogic32 _ _ _ Shared03.fact219 fact553 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact555 : TopologyByExample.TDSpace (sp41) :=
  propLogic32 _ _ _ Shared01.fact343 Shared03.fact790 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact556 : ¬(T1Space (sp41)) :=
  propLogic27 _ _ _ Shared02.fact1038 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact557 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic27 _ _ _ Shared02.fact1020 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact558 : ¬(T2Space (sp41)) :=
  propLogic27 _ _ _ Shared02.fact1043 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact559 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic30 _ _ _ Shared03.fact767 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact560 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic27 _ _ _ Shared02.fact1019 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact561 : ¬(Finite (sp41)) :=
  propLogic27 _ _ _ Shared02.fact1012 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact562 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic30 _ _ _ Shared03.fact635 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact563 : ¬(T1Space (sp39)) :=
  propLogic27 _ _ _ Shared02.fact1038 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact564 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic27 _ _ _ Shared02.fact1020 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact565 : ¬(T2Space (sp39)) :=
  propLogic27 _ _ _ Shared02.fact1043 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact566 : TopologyByExample.DSpace (sp39) :=
  propLogic32 _ _ _ Shared02.fact1026 Shared03.fact610 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact567 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic30 _ _ _ Shared03.fact642 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact568 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic30 _ _ _ Shared03.fact632 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact569 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic30 _ _ _ Shared02.fact1240 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact570 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic30 _ _ _ Shared02.fact1291 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact571 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic30 _ _ _ Shared02.fact1242 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact572 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic30 _ _ _ Shared02.fact1246 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact573 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic32 _ _ _ Shared03.fact1082 Shared01.fact745 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact574 : ¬(CompactSpace (sp39)) :=
  propLogic27 _ _ _ Shared03.fact1078 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact575 : LocallyCompactSpace (sp39) :=
  propLogic32 _ _ _ Shared03.fact1081 Shared01.fact755 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact576 : PrespectralSpace (sp39) :=
  propLogic32 _ _ _ Shared02.fact1004 Shared01.fact744 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact577 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic32 _ _ _ Shared03.fact1072 Shared03.fact598 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact578 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic27 _ _ _ Shared03.fact1089 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact579 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic27 _ _ _ Shared02.fact1019 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact580 : ¬(Finite (sp39)) :=
  propLogic27 _ _ _ Shared02.fact1012 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact581 : Countable (sp39) :=
  propLogic32 _ _ _ Shared03.fact1084 Shared01.fact746 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact582 : FirstCountableTopology (sp39) :=
  propLogic32 _ _ _ Shared02.fact1014 Shared03.fact617 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact583 : SecondCountableTopology (sp39) :=
  propLogic32 _ _ _ Shared02.fact1030 Shared03.fact626 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact584 : ¬(BaireSpace (sp39)) :=
  propLogic30 _ _ _ Shared02.fact1244 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact585 : T0Space (sp39) :=
  propLogic32 _ _ _ Shared03.fact1095 Shared03.fact639 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact586 : TopologyByExample.TDSpace (sp68) :=
  propLogic72 _ _ _ Shared01.fact343 Shared03.fact756 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact587 : ¬(T1Space (sp68)) :=
  propLogic39 _ _ _ Shared02.fact1038 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact588 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic37 _ _ _ Shared02.fact270 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact589 : ¬(T2Space (sp68)) :=
  propLogic37 _ _ _ Shared02.fact274 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact590 : TopologyByExample.DSpace (sp68) :=
  propLogic72 _ _ _ Shared02.fact1026 Shared03.fact609 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact591 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic37 _ _ _ Shared03.fact629 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact592 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic37 _ _ _ Shared03.fact630 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact593 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic37 _ _ _ Shared03.fact766 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact594 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic37 _ _ _ Shared03.fact784 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact595 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic37 _ _ _ Shared03.fact769 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact596 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic37 _ _ _ Shared03.fact768 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact597 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic72 _ _ _ Shared03.fact1082 Shared03.fact744 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact598 : ¬(CompactSpace (sp68)) :=
  propLogic39 _ _ _ Shared03.fact1078 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact599 : LocallyCompactSpace (sp68) :=
  propLogic72 _ _ _ Shared03.fact1081 Shared03.fact743 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact600 : PrespectralSpace (sp68) :=
  propLogic72 _ _ _ Shared02.fact1004 Shared03.fact741 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact601 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic72 _ _ _ Shared03.fact1072 Shared02.fact253 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact602 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic39 _ _ _ Shared03.fact1089 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact603 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic37 _ _ _ Shared02.fact276 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact604 : ¬(Finite (sp68)) :=
  propLogic37 _ _ _ Shared02.fact267 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact605 : Countable (sp68) :=
  propLogic72 _ _ _ Shared03.fact1084 Shared03.fact732 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact606 : FirstCountableTopology (sp68) :=
  propLogic72 _ _ _ Shared02.fact1014 Shared03.fact616 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact607 : SecondCountableTopology (sp68) :=
  propLogic72 _ _ _ Shared02.fact1030 Shared03.fact615 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact608 : ¬(BaireSpace (sp68)) :=
  propLogic37 _ _ _ Shared03.fact735 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact609 : T0Space (sp68) :=
  propLogic72 _ _ _ Shared03.fact1095 Shared03.fact638 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact610 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic27 _ _ _ Shared03.fact213 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact611 : ¬(T1Space (sp28)) :=
  propLogic27 _ _ _ Shared03.fact411 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact612 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic27 _ _ _ Shared03.fact409 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact613 : ¬(T2Space (sp28)) :=
  propLogic27 _ _ _ Shared03.fact412 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact614 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic30 _ _ _ Shared00.fact1285 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact615 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic30 _ _ _ Shared00.fact1299 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact616 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic30 _ _ _ Shared00.fact1295 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact617 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic27 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact618 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic32 _ _ _ Shared03.fact410 Shared00.fact1293 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact619 : TopologyByExample.BSpace (sp60) :=
  propLogic56 _ _ _ Shared02.fact1003 Shared02.fact349 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact620 : TopologyByExample.BSpace (sp28) :=
  propLogic32 _ _ _ Shared03.fact165 fact619 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact621 : TopologyByExample.CSpace (sp60) :=
  propLogic56 _ _ _ Shared02.fact1025 Shared02.fact351 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact622 : TopologyByExample.CSpace (sp28) :=
  propLogic32 _ _ _ Shared03.fact166 fact621 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact623 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic32 _ _ _ Shared03.fact168 Shared00.fact1284 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact624 : ¬(CompactSpace (sp28)) :=
  propLogic30 _ _ _ Shared00.fact1282 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact625 : LocallyCompactSpace (sp28) :=
  propLogic32 _ _ _ Shared03.fact167 Shared00.fact1289 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact626 : PrespectralSpace (sp28) :=
  propLogic32 _ _ _ Shared03.fact405 Shared00.fact1283 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact627 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic56 _ _ _ Shared03.fact1072 Shared02.fact353 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact628 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic32 _ _ _ Shared03.fact404 fact627 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact629 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic30 _ _ _ Shared00.fact1290 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact630 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic27 _ _ _ Shared03.fact414 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact631 : ¬(Finite (sp28)) :=
  propLogic27 _ _ _ Shared03.fact406 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact632 : Countable (sp60) :=
  propLogic56 _ _ _ Shared03.fact1084 Shared03.fact179 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact633 : Countable (sp28) :=
  propLogic32 _ _ _ Shared03.fact177 fact632 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact634 : FirstCountableTopology (sp28) :=
  propLogic32 _ _ _ Shared03.fact408 Shared00.fact1287 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact635 : SecondCountableTopology (sp28) :=
  propLogic32 _ _ _ Shared03.fact407 Shared00.fact1294 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact636 : ¬(BaireSpace (sp28)) :=
  propLogic30 _ _ _ Shared00.fact1281 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact637 : T0Space (sp28) :=
  propLogic32 _ _ _ Shared03.fact219 Shared00.fact1296 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact638 : TopologyByExample.TDSpace (sp60) :=
  propLogic56 _ _ _ Shared01.fact343 Shared03.fact789 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact639 : AlexandrovDiscrete (sp60) :=
  propLogic56 _ _ _ Shared03.fact1080 Shared03.fact170 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact640 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic31 _ _ fact562 («conditional_rule.open-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition641 : Nonempty (sp39) := by
  have h1314 : Nonempty TopologyByExample.KhalimskyLine := condition385
  let : Nonempty TopologyByExample.KhalimskyLine := h1314
  have h1313 : Nonempty (sp39) := inferInstance
  exact h1313
private theorem fact642 : ¬(T1Space (sp16)) :=
  have _h1315 : Nonempty (sp39) := condition641
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact643 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1318 : Nonempty (sp39) := condition641
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact644 : ¬(T2Space (sp16)) :=
  have _h1321 : Nonempty (sp39) := condition641
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact645 : TopologyByExample.DSpace (sp16) :=
  propLogic33 _ _ fact566 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact646 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic31 _ _ fact567 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact647 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic31 _ _ fact568 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact648 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic31 _ _ fact569 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact649 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic31 _ _ fact570 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact650 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic31 _ _ fact571 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact651 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic31 _ _ fact572 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact652 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic33 _ _ fact573 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact653 : CompactSpace (sp16) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact654 : LocallyCompactSpace (sp16) :=
  propLogic33 _ _ fact575 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact655 : PrespectralSpace (sp16) :=
  propLogic33 _ _ fact576 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact656 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic33 _ _ fact577 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact657 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic31 _ _ fact578 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact658 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1350 : Nonempty (sp39) := condition641
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact659 : ¬(Finite (sp16)) :=
  propLogic31 _ _ fact580 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact660 : Countable (sp16) :=
  propLogic33 _ _ fact581 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact661 : FirstCountableTopology (sp16) :=
  propLogic33 _ _ fact582 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact662 : SecondCountableTopology (sp16) :=
  propLogic33 _ _ fact583 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact663 : ¬(BaireSpace (sp16)) :=
  propLogic31 _ _ fact584 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact664 : T0Space (sp16) :=
  propLogic33 _ _ fact585 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact665 : TopologyByExample.TDSpace (sp46) :=
  propLogic33 _ _ fact586 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition666 : Nonempty (sp68) := by
  have h1368 : Nonempty TopologyByExample.KhalimskyLine := condition385
  let : Nonempty TopologyByExample.KhalimskyLine := h1368
  have h1367 : Nonempty (sp68) := inferInstance
  exact h1367
private theorem fact667 : ¬(T1Space (sp46)) :=
  have _h1369 : Nonempty (sp68) := condition666
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact668 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1372 : Nonempty (sp68) := condition666
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact669 : ¬(T2Space (sp46)) :=
  have _h1375 : Nonempty (sp68) := condition666
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact670 : TopologyByExample.DSpace (sp46) :=
  propLogic33 _ _ fact590 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact671 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic31 _ _ fact591 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact672 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic31 _ _ fact592 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact673 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic31 _ _ fact593 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact674 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic31 _ _ fact594 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact675 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic31 _ _ fact595 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact676 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic31 _ _ fact596 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact677 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic33 _ _ fact597 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact678 : CompactSpace (sp46) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact679 : LocallyCompactSpace (sp46) :=
  propLogic33 _ _ fact599 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact680 : PrespectralSpace (sp46) :=
  propLogic33 _ _ fact600 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact681 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic33 _ _ fact601 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact682 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic31 _ _ fact602 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact683 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1404 : Nonempty (sp68) := condition666
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact684 : ¬(Finite (sp46)) :=
  propLogic31 _ _ fact604 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact685 : Countable (sp46) :=
  propLogic33 _ _ fact605 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact686 : FirstCountableTopology (sp46) :=
  propLogic33 _ _ fact606 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact687 : SecondCountableTopology (sp46) :=
  propLogic33 _ _ fact607 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact688 : ¬(BaireSpace (sp46)) :=
  propLogic31 _ _ fact608 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact689 : T0Space (sp46) :=
  propLogic33 _ _ fact609 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact690 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic31 _ _ fact610 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition691 : Nonempty (sp28) := by
  have h1422 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  let : Nonempty TopologyByExample.NatTopScottSpace := h1422
  have h1421 : Nonempty (sp28) := inferInstance
  exact h1421
private theorem fact692 : ¬(T1Space (sp7)) :=
  have _h1423 : Nonempty (sp28) := condition691
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact693 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1426 : Nonempty (sp28) := condition691
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact694 : ¬(T2Space (sp7)) :=
  have _h1429 : Nonempty (sp28) := condition691
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact695 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic31 _ _ fact614 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact696 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic31 _ _ fact615 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact697 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic31 _ _ fact616 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact698 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic31 _ _ fact617 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact699 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic33 _ _ fact618 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact700 : TopologyByExample.BSpace (sp7) :=
  propLogic33 _ _ fact620 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact701 : TopologyByExample.CSpace (sp7) :=
  propLogic33 _ _ fact622 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact702 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic33 _ _ fact623 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact703 : CompactSpace (sp7) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact704 : LocallyCompactSpace (sp7) :=
  propLogic33 _ _ fact625 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact705 : PrespectralSpace (sp7) :=
  propLogic33 _ _ fact626 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact706 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic33 _ _ fact628 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact707 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic31 _ _ fact629 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact708 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1458 : Nonempty (sp28) := condition691
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact709 : ¬(Finite (sp7)) :=
  propLogic31 _ _ fact631 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact710 : Countable (sp7) :=
  propLogic33 _ _ fact633 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact711 : FirstCountableTopology (sp7) :=
  propLogic33 _ _ fact634 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact712 : SecondCountableTopology (sp7) :=
  propLogic33 _ _ fact635 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact713 : ¬(BaireSpace (sp7)) :=
  propLogic31 _ _ fact636 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact714 : T0Space (sp7) :=
  propLogic33 _ _ fact637 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact715 : TopologyByExample.TDSpace (sp32) :=
  propLogic33 _ _ fact638 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition716 : Nonempty (sp60) := by
  have h1476 : Nonempty TopologyByExample.KhalimskyLine := condition385
  let : Nonempty TopologyByExample.KhalimskyLine := h1476
  have h1475 : Nonempty (sp60) := inferInstance
  exact h1475
private theorem fact717 : ¬(T1Space (sp32)) :=
  have _h1477 : Nonempty (sp60) := condition716
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact718 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h1480 : Nonempty (sp60) := condition716
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact719 : ¬(T2Space (sp32)) :=
  have _h1483 : Nonempty (sp60) := condition716
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact720 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic31 _ _ Shared00.fact1285 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact721 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic31 _ _ Shared00.fact1299 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact722 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic31 _ _ Shared00.fact1295 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact723 : AlexandrovDiscrete (sp32) :=
  propLogic33 _ _ fact639 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact724 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic33 _ _ Shared00.fact1293 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact725 : TopologyByExample.BSpace (sp32) :=
  propLogic33 _ _ fact619 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact726 : TopologyByExample.CSpace (sp32) :=
  propLogic33 _ _ fact621 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact727 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic33 _ _ Shared00.fact1284 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact728 : CompactSpace (sp32) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact729 : LocallyCompactSpace (sp32) :=
  propLogic33 _ _ Shared00.fact1289 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact730 : PrespectralSpace (sp32) :=
  propLogic33 _ _ Shared00.fact1283 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact731 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic33 _ _ fact627 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact732 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic31 _ _ Shared00.fact1290 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact733 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h1512 : Nonempty (sp60) := condition716
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact734 : ¬(Finite (sp32)) :=
  propLogic31 _ _ Shared00.fact1286 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact735 : Countable (sp32) :=
  propLogic33 _ _ fact632 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact736 : FirstCountableTopology (sp32) :=
  propLogic33 _ _ Shared00.fact1287 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact737 : SecondCountableTopology (sp32) :=
  propLogic33 _ _ Shared00.fact1294 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact738 : ¬(BaireSpace (sp32)) :=
  propLogic31 _ _ Shared00.fact1281 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact739 : T0Space (sp32) :=
  propLogic33 _ _ Shared00.fact1296 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact740 : TopologyByExample.TDSpace (sp4) :=
  propLogic33 _ _ Shared02.fact1067 («conditional_rule.closed-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition741 : Nonempty (sp70) := by
  have h1530 : Nonempty (sp70) := inferInstance
  exact h1530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition742 : Nonempty (sp23) := by
  have h1531 : Nonempty (sp70) := condition741
  let : Nonempty (sp70) := h1531
  have h1529 : Nonempty (sp23) := inferInstance
  exact h1529
private theorem fact743 : ¬(T1Space (sp4)) :=
  have _h1532 : Nonempty (sp23) := condition742
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact744 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1535 : Nonempty (sp23) := condition742
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact745 : ¬(T2Space (sp4)) :=
  have _h1538 : Nonempty (sp23) := condition742
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact746 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic31 _ _ Shared02.fact1060 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact747 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic31 _ _ fact31 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact748 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic31 _ _ fact33 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact749 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic28 _ _ fact36 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact750 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic36 _ _ _ fact38 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact751 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic31 _ _ fact49 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact752 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic31 _ _ fact51 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact753 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic33 _ _ Shared02.fact1057 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact754 : ¬(CompactSpace (sp4)) :=
  propLogic31 _ _ fact53 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact755 : LocallyCompactSpace (sp4) :=
  propLogic33 _ _ fact57 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact756 : ¬(PrespectralSpace (sp4)) :=
  propLogic31 _ _ fact58 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact757 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic31 _ _ fact60 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact758 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic31 _ _ fact65 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact759 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1567 : Nonempty (sp23) := condition742
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact760 : ¬(Finite (sp4)) :=
  propLogic31 _ _ fact69 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact761 : ¬(Countable (sp4)) :=
  propLogic31 _ _ fact74 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact762 : ¬(FirstCountableTopology (sp4)) :=
  propLogic31 _ _ fact79 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact763 : ¬(SecondCountableTopology (sp4)) :=
  propLogic31 _ _ fact82 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact764 : BaireSpace (sp4) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact765 : T0Space (sp4) :=
  propLogic33 _ _ Shared02.fact1072 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact766 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp19)) :=
  propLogic33 _ _ fact91 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition767 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1585 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1585
private theorem fact768 : ¬(TopologyByExample.TDSpace (sp54)) :=
  have _h1584 : Nonempty (sp71) := condition24
  have _h1586 : Nonempty TopologyByExample.SpecRealSpace := condition767
  propLogic34 _ _ _ Shared03.fact1065 («conditional_rule.product-t-d» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact769 : ¬(T1Space (sp54)) :=
  have _h1589 : Nonempty (sp71) := condition24
  have _h1590 : Nonempty TopologyByExample.SpecRealSpace := condition767
  propLogic34 _ _ _ Shared03.fact1066 («conditional_rule.product-t1» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact770 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1593 : Nonempty (sp71) := condition24
  have _h1594 : Nonempty TopologyByExample.SpecRealSpace := condition767
  propLogic57 _ _ _ Shared03.fact317 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact771 : ¬(T2Space (sp54)) :=
  have _h1597 : Nonempty (sp71) := condition24
  have _h1598 : Nonempty TopologyByExample.SpecRealSpace := condition767
  propLogic29 _ _ _ Shared03.fact321 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact772 : TopologyByExample.DSpace (sp54) :=
  propLogic6 _ _ _ Shared03.fact314 Shared03.fact1060 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact773 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic6 _ _ _ Shared03.fact322 Shared03.fact1059 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact774 : TopologyByExample.SoberSpace (sp54) :=
  propLogic6 _ _ _ Shared03.fact319 Shared03.fact1058 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact775 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h1607 : Nonempty (sp71) := condition24
  have _h1608 : Nonempty TopologyByExample.SpecRealSpace := condition767
  propLogic29 _ _ _ Shared03.fact298 («conditional_rule.product-alexandrov» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact776 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h1611 : Nonempty (sp71) := condition24
  have _h1612 : Nonempty TopologyByExample.SpecRealSpace := condition767
  propLogic35 _ _ _ _ _ Shared03.fact318 («conditional_rule.product-scott-transfers» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact777 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h1615 : Nonempty (sp71) := condition24
  have _h1616 : Nonempty TopologyByExample.SpecRealSpace := condition767
  propLogic29 _ _ _ Shared03.fact297 («conditional_rule.product-b-space» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact778 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h1619 : Nonempty (sp71) := condition24
  have _h1620 : Nonempty TopologyByExample.SpecRealSpace := condition767
  propLogic29 _ _ _ Shared03.fact303 («conditional_rule.product-c-space» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact779 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic6 _ _ _ Shared03.fact311 Shared03.fact1055 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact780 : ¬(CompactSpace (sp54)) :=
  have _h1625 : Nonempty (sp71) := condition24
  have _h1626 : Nonempty TopologyByExample.SpecRealSpace := condition767
  propLogic29 _ _ _ Shared03.fact307 («conditional_rule.product-compact» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact781 : LocallyCompactSpace (sp54) :=
  propLogic6 _ _ _ Shared03.fact310 Shared03.fact1054 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact782 : ¬(PrespectralSpace (sp54)) :=
  have _h1631 : Nonempty (sp71) := condition24
  have _h1632 : Nonempty TopologyByExample.SpecRealSpace := condition767
  propLogic29 _ _ _ Shared03.fact296 («conditional_rule.product-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact783 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h1635 : Nonempty (sp71) := condition24
  have _h1636 : Nonempty TopologyByExample.SpecRealSpace := condition767
  propLogic60 _ _ _ _ _ Shared03.fact304 («conditional_rule.product-coherent-transfers» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact784 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h1639 : Nonempty (sp71) := condition24
  have _h1640 : Nonempty TopologyByExample.SpecRealSpace := condition767
  propLogic29 _ _ _ Shared03.fact315 («conditional_rule.product-noetherian» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact785 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1643 : Nonempty (sp71) := condition24
  have _h1644 : Nonempty TopologyByExample.SpecRealSpace := condition767
  propLogic29 _ _ _ Shared03.fact323 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact786 : ¬(Finite (sp54)) :=
  have _h1647 : Nonempty (sp71) := condition24
  have _h1648 : Nonempty TopologyByExample.SpecRealSpace := condition767
  propLogic29 _ _ _ Shared03.fact316 («conditional_rule.product-finite» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact787 : ¬(Countable (sp54)) :=
  have _h1651 : Nonempty (sp71) := condition24
  have _h1652 : Nonempty TopologyByExample.SpecRealSpace := condition767
  propLogic29 _ _ _ Shared03.fact313 («conditional_rule.product-countable» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact788 : ¬(FirstCountableTopology (sp54)) :=
  have _h1655 : Nonempty (sp71) := condition24
  propLogic16 _ _ Shared03.fact1045 («conditional_rule.product-first-countable-second-factor» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact789 : ¬(SecondCountableTopology (sp54)) :=
  have _h1658 : Nonempty (sp71) := condition24
  propLogic16 _ _ Shared03.fact1064 («conditional_rule.product-second-countable-second-factor» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact790 : BaireSpace (sp54) :=
  have _h1661 : Nonempty (sp71) := condition24
  have _h1662 : Nonempty TopologyByExample.SpecRealSpace := condition767
  propLogic61 _ _ _ _ _ _ _ Shared03.fact300 Shared03.fact1054 Shared03.fact1059 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact791 : T0Space (sp54) :=
  propLogic6 _ _ _ Shared03.fact320 Shared03.fact1057 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact792 : TopologyByExample.TDSpace (sp47) :=
  propLogic6 _ _ _ Shared02.fact1063 Shared02.fact390 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition793 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1670 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1670
private theorem fact794 : ¬(T1Space (sp47)) :=
  have _h1669 : Nonempty (sp70) := condition741
  have _h1671 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic34 _ _ _ Shared02.fact391 («conditional_rule.product-t1» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact795 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1674 : Nonempty (sp70) := condition741
  have _h1675 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic70 _ _ _ Shared02.fact385 («conditional_rule.product-kc-space-factors» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact796 : ¬(T2Space (sp47)) :=
  have _h1678 : Nonempty (sp70) := condition741
  have _h1679 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic34 _ _ _ Shared02.fact392 («conditional_rule.product-t2» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact797 : TopologyByExample.DSpace (sp70) :=
  propLogic1 _ _ Shared02.fact1062 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp70)))
private theorem fact798 : TopologyByExample.DSpace (sp47) :=
  propLogic6 _ _ _ fact797 Shared03.fact853 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact799 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic85 _ _ _ _ _ _ _ _ _ _ Shared02.fact1047 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact800 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic6 _ _ _ fact799 Shared03.fact855 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact801 : TopologyByExample.SoberSpace (sp47) :=
  propLogic6 _ _ _ fact54 Shared03.fact854 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact802 : ¬(AlexandrovDiscrete (sp47)) :=
  have _h1692 : Nonempty (sp70) := condition741
  have _h1693 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ fact35 («conditional_rule.product-alexandrov» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact803 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  have _h1696 : Nonempty (sp70) := condition741
  have _h1697 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic35 _ _ _ _ _ fact37 («conditional_rule.product-scott-transfers» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact804 : ¬(TopologyByExample.BSpace (sp47)) :=
  have _h1700 : Nonempty (sp70) := condition741
  have _h1701 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ fact48 («conditional_rule.product-b-space» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact805 : ¬(TopologyByExample.CSpace (sp47)) :=
  have _h1704 : Nonempty (sp70) := condition741
  have _h1705 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ fact50 («conditional_rule.product-c-space» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact806 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic6 _ _ _ Shared02.fact1053 Shared02.fact380 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact807 : CompactSpace (sp70) :=
  propLogic12 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact808 : CompactSpace (sp47) :=
  propLogic6 _ _ _ fact807 Shared03.fact870 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact809 : LocallyCompactSpace (sp47) :=
  propLogic6 _ _ _ fact55 Shared03.fact850 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact810 : ¬(PrespectralSpace (sp47)) :=
  have _h1716 : Nonempty (sp70) := condition741
  have _h1717 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ fact47 («conditional_rule.product-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact811 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  have _h1720 : Nonempty (sp70) := condition741
  have _h1721 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic54 _ _ _ _ _ Shared03.fact865 («conditional_rule.product-coherent-transfers» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact812 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  have _h1724 : Nonempty (sp70) := condition741
  have _h1725 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ fact64 («conditional_rule.product-noetherian» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact813 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1728 : Nonempty (sp70) := condition741
  have _h1729 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ fact46 («conditional_rule.product-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact814 : ¬(Finite (sp47)) :=
  have _h1732 : Nonempty (sp70) := condition741
  have _h1733 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ fact68 («conditional_rule.product-finite» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact815 : ¬(Countable (sp47)) :=
  have _h1736 : Nonempty (sp70) := condition741
  have _h1737 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ fact73 («conditional_rule.product-countable» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact816 : ¬(FirstCountableTopology (sp47)) :=
  have _h1740 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic16 _ _ fact78 («conditional_rule.product-first-countable-first-factor» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact817 : ¬(SecondCountableTopology (sp47)) :=
  have _h1743 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic16 _ _ fact81 («conditional_rule.product-second-countable-first-factor» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact818 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ _ Shared02.fact1050 Shared02.fact1049 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact819 : BaireSpace (sp70) :=
  propLogic19 _ _ fact818 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact820 : BaireSpace (sp47) :=
  have _h1750 : Nonempty (sp70) := condition741
  have _h1751 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic61 _ _ _ _ _ _ _ fact819 Shared03.fact850 Shared03.fact855 («conditional_rule.product-baire-transfers» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact821 : T0Space (sp47) :=
  propLogic6 _ _ _ Shared02.fact1069 Shared03.fact884 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact822 : TopologyByExample.TDSpace (sp58) :=
  propLogic33 _ _ Shared02.fact1063 («conditional_rule.open-extension-t-d» (X := (sp70)))
private theorem fact823 : ¬(T1Space (sp58)) :=
  have _h1758 : Nonempty (sp70) := condition741
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp70)))
private theorem fact824 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h1761 : Nonempty (sp70) := condition741
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp70)))
private theorem fact825 : ¬(T2Space (sp58)) :=
  have _h1764 : Nonempty (sp70) := condition741
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp70)))
private theorem fact826 : TopologyByExample.DSpace (sp58) :=
  propLogic33 _ _ fact797 («conditional_rule.open-extension-d-space» (X := (sp70)))
private theorem fact827 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic33 _ _ fact799 («conditional_rule.open-extension-well-filtered» (X := (sp70)))
private theorem fact828 : TopologyByExample.SoberSpace (sp58) :=
  propLogic33 _ _ fact54 («conditional_rule.open-extension-sober» (X := (sp70)))
private theorem fact829 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic31 _ _ fact35 («conditional_rule.open-extension-alexandrov» (X := (sp70)))
private theorem fact830 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic31 _ _ fact37 («conditional_rule.open-extension-scott» (X := (sp70)))
private theorem fact831 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic31 _ _ fact48 («conditional_rule.open-extension-b-space» (X := (sp70)))
private theorem fact832 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic31 _ _ fact50 («conditional_rule.open-extension-c-space» (X := (sp70)))
private theorem fact833 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic33 _ _ Shared02.fact1053 («conditional_rule.open-extension-core-compact» (X := (sp70)))
private theorem fact834 : CompactSpace (sp58) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp70)))
private theorem fact835 : LocallyCompactSpace (sp58) :=
  propLogic33 _ _ fact55 («conditional_rule.open-extension-locally-compact» (X := (sp70)))
private theorem fact836 : ¬(PrespectralSpace (sp58)) :=
  propLogic31 _ _ fact47 («conditional_rule.open-extension-compact-open-basis» (X := (sp70)))
private theorem fact837 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic80 _ _ _ _ _ _ _ _ _ _ Shared02.fact1047 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact838 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic33 _ _ fact837 («conditional_rule.open-extension-coherent» (X := (sp70)))
private theorem fact839 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic31 _ _ fact64 («conditional_rule.open-extension-noetherian» (X := (sp70)))
private theorem fact840 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h1795 : Nonempty (sp70) := condition741
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact841 : ¬(Finite (sp58)) :=
  propLogic31 _ _ fact68 («conditional_rule.open-extension-finite» (X := (sp70)))
private theorem fact842 : ¬(Countable (sp58)) :=
  propLogic31 _ _ fact73 («conditional_rule.open-extension-countable» (X := (sp70)))
private theorem fact843 : ¬(FirstCountableTopology (sp58)) :=
  propLogic31 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (sp70)))
private theorem fact844 : ¬(SecondCountableTopology (sp58)) :=
  propLogic31 _ _ fact81 («conditional_rule.open-extension-second-countable» (X := (sp70)))
private theorem fact845 : BaireSpace (sp58) :=
  propLogic33 _ _ fact819 («conditional_rule.open-extension-baire» (X := (sp70)))
private theorem fact846 : T0Space (sp58) :=
  propLogic33 _ _ Shared02.fact1069 («conditional_rule.open-extension-t0» (X := (sp70)))
private theorem fact847 : T2Space (sp70) :=
  propLogic112 _ _ _ Shared02.fact1047 Shared02.fact1049 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact848 : TopologyByExample.TDSpace (sp15) :=
  propLogic33 _ _ fact164 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition849 : Nonempty (sp40) := by
  have h1815 : Nonempty TopologyByExample.LongRay := condition261
  let : Nonempty TopologyByExample.LongRay := h1815
  have h1814 : Nonempty (sp40) := inferInstance
  exact h1814
private theorem fact850 : ¬(T1Space (sp15)) :=
  have _h1816 : Nonempty (sp40) := condition849
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact851 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h1819 : Nonempty (sp40) := condition849
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact852 : ¬(T2Space (sp15)) :=
  have _h1822 : Nonempty (sp40) := condition849
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact853 : TopologyByExample.DSpace (sp15) :=
  propLogic33 _ _ fact168 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact854 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic31 _ _ fact169 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact855 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic31 _ _ fact170 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact856 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic28 _ _ fact171 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact857 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic36 _ _ _ fact172 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact858 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic31 _ _ fact173 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact859 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic31 _ _ fact174 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact860 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic33 _ _ fact175 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact861 : ¬(CompactSpace (sp15)) :=
  propLogic31 _ _ fact176 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact862 : LocallyCompactSpace (sp15) :=
  propLogic33 _ _ fact177 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact863 : ¬(PrespectralSpace (sp15)) :=
  propLogic31 _ _ fact178 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact864 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic31 _ _ fact179 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact865 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic31 _ _ fact180 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact866 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h1851 : Nonempty (sp40) := condition849
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact867 : ¬(Finite (sp15)) :=
  propLogic31 _ _ fact182 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact868 : ¬(Countable (sp15)) :=
  propLogic31 _ _ fact183 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact869 : FirstCountableTopology (sp15) :=
  propLogic33 _ _ fact184 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact870 : ¬(SecondCountableTopology (sp15)) :=
  propLogic31 _ _ fact185 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact871 : BaireSpace (sp15) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact872 : T0Space (sp15) :=
  propLogic33 _ _ fact187 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact873 : TopologyByExample.TDSpace (sp55) :=
  propLogic6 _ _ _ Shared03.fact343 Shared02.fact390 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact874 : ¬(T1Space (sp55)) :=
  have _h1868 : Nonempty TopologyByExample.LongRay := condition261
  have _h1869 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic34 _ _ _ Shared02.fact391 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact875 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1872 : Nonempty TopologyByExample.LongRay := condition261
  have _h1873 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic70 _ _ _ Shared02.fact385 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact876 : ¬(T2Space (sp55)) :=
  have _h1876 : Nonempty TopologyByExample.LongRay := condition261
  have _h1877 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic34 _ _ _ Shared02.fact392 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact877 : TopologyByExample.DSpace (sp55) :=
  propLogic6 _ _ _ Shared03.fact352 Shared03.fact853 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact878 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic6 _ _ _ Shared03.fact360 Shared03.fact855 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact879 : TopologyByExample.SoberSpace (sp55) :=
  propLogic6 _ _ _ Shared03.fact358 Shared03.fact854 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact880 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h1886 : Nonempty TopologyByExample.LongRay := condition261
  have _h1887 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ Shared03.fact330 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact881 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h1890 : Nonempty TopologyByExample.LongRay := condition261
  have _h1891 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic35 _ _ _ _ _ Shared03.fact356 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact882 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h1894 : Nonempty TopologyByExample.LongRay := condition261
  have _h1895 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ Shared03.fact337 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact883 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h1898 : Nonempty TopologyByExample.LongRay := condition261
  have _h1899 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ Shared03.fact344 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact884 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic6 _ _ _ Shared03.fact348 Shared02.fact380 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact885 : ¬(CompactSpace (sp55)) :=
  have _h1904 : Nonempty TopologyByExample.LongRay := condition261
  have _h1905 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ Shared03.fact346 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact886 : LocallyCompactSpace (sp55) :=
  propLogic6 _ _ _ Shared03.fact347 Shared03.fact850 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact887 : ¬(PrespectralSpace (sp55)) :=
  have _h1910 : Nonempty TopologyByExample.LongRay := condition261
  have _h1911 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ Shared03.fact336 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact888 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h1914 : Nonempty TopologyByExample.LongRay := condition261
  have _h1915 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic54 _ _ _ _ _ Shared03.fact865 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact889 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h1918 : Nonempty TopologyByExample.LongRay := condition261
  have _h1919 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ Shared03.fact355 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact890 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1922 : Nonempty TopologyByExample.LongRay := condition261
  have _h1923 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ Shared03.fact335 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact891 : ¬(Finite (sp55)) :=
  have _h1926 : Nonempty TopologyByExample.LongRay := condition261
  have _h1927 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ Shared03.fact353 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact892 : ¬(Countable (sp55)) :=
  have _h1930 : Nonempty TopologyByExample.LongRay := condition261
  have _h1931 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic29 _ _ _ Shared03.fact351 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact893 : FirstCountableTopology (sp55) :=
  propLogic6 _ _ _ Shared03.fact354 Shared03.fact874 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact894 : ¬(SecondCountableTopology (sp55)) :=
  have _h1936 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic16 _ _ Shared03.fact357 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact895 : BaireSpace (sp55) :=
  have _h1939 : Nonempty TopologyByExample.LongRay := condition261
  have _h1940 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic61 _ _ _ _ _ _ _ Shared03.fact342 Shared03.fact850 Shared03.fact855 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact896 : T0Space (sp55) :=
  propLogic6 _ _ _ Shared03.fact359 Shared03.fact884 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact897 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic31 _ _ Shared03.fact1114 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition898 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := by
  have h1948 : Nonempty TopologyByExample.LongRay := condition261
  let : Nonempty TopologyByExample.LongRay := h1948
  have h1947 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := inferInstance
  exact h1947
private theorem fact899 : ¬(T1Space (sp37)) :=
  have _h1949 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition898
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact900 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h1952 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition898
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact901 : ¬(T2Space (sp37)) :=
  have _h1955 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition898
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact902 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic31 _ _ Shared03.fact1106 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact903 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic31 _ _ Shared03.fact1116 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact904 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic31 _ _ Shared03.fact1113 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact905 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic28 _ _ Shared03.fact1098 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact906 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic36 _ _ _ Shared03.fact1111 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact907 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic31 _ _ Shared03.fact1099 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact908 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic31 _ _ Shared03.fact1100 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact909 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic33 _ _ Shared03.fact1104 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact910 : ¬(CompactSpace (sp37)) :=
  propLogic31 _ _ Shared03.fact1102 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact911 : LocallyCompactSpace (sp37) :=
  propLogic33 _ _ Shared03.fact1109 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact912 : ¬(PrespectralSpace (sp37)) :=
  propLogic31 _ _ Shared03.fact1103 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact913 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic33 _ _ Shared03.fact1101 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact914 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic31 _ _ Shared03.fact1110 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact915 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h1984 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition898
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact916 : ¬(Finite (sp37)) :=
  propLogic31 _ _ Shared03.fact1107 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact917 : ¬(Countable (sp37)) :=
  propLogic31 _ _ Shared03.fact1105 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact918 : FirstCountableTopology (sp37) :=
  propLogic33 _ _ Shared03.fact1108 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact919 : ¬(SecondCountableTopology (sp37)) :=
  propLogic31 _ _ Shared03.fact1112 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact920 : BaireSpace (sp37) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact921 : T0Space (sp37) :=
  propLogic33 _ _ Shared03.fact1115 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact922 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic31 _ _ fact188 («conditional_rule.closed-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition923 : Nonempty (sp44) := by
  have h2002 : Nonempty TopologyByExample.LongRay := condition261
  let : Nonempty TopologyByExample.LongRay := h2002
  have h2001 : Nonempty (sp44) := inferInstance
  exact h2001
private theorem fact924 : ¬(T1Space (sp20)) :=
  have _h2003 : Nonempty (sp44) := condition923
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact925 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h2006 : Nonempty (sp44) := condition923
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact926 : ¬(T2Space (sp20)) :=
  have _h2009 : Nonempty (sp44) := condition923
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact927 : TopologyByExample.DSpace (sp20) :=
  propLogic33 _ _ fact192 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact928 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic31 _ _ fact193 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact929 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic31 _ _ fact194 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact930 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic28 _ _ fact195 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact931 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic36 _ _ _ fact196 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact932 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic31 _ _ fact197 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact933 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic31 _ _ fact198 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact934 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic33 _ _ fact199 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact935 : ¬(CompactSpace (sp20)) :=
  propLogic31 _ _ fact200 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact936 : LocallyCompactSpace (sp20) :=
  propLogic33 _ _ fact201 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact937 : ¬(PrespectralSpace (sp20)) :=
  propLogic31 _ _ fact202 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact938 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic33 _ _ fact203 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact939 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic31 _ _ fact204 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact940 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h2038 : Nonempty (sp44) := condition923
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact941 : ¬(Finite (sp20)) :=
  propLogic31 _ _ fact206 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact942 : ¬(Countable (sp20)) :=
  propLogic31 _ _ fact207 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact943 : FirstCountableTopology (sp20) :=
  propLogic33 _ _ fact208 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact944 : ¬(SecondCountableTopology (sp20)) :=
  propLogic31 _ _ fact209 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact945 : BaireSpace (sp20) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact946 : T0Space (sp20) :=
  propLogic33 _ _ fact211 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact947 : TopologyByExample.TDSpace (sp48) :=
  propLogic33 _ _ fact236 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact948 : ¬(T1Space (sp48)) :=
  have _h2055 : Nonempty (sp69) := condition262
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact949 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2058 : Nonempty (sp69) := condition262
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact950 : ¬(T2Space (sp48)) :=
  have _h2061 : Nonempty (sp69) := condition262
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact951 : TopologyByExample.DSpace (sp48) :=
  propLogic33 _ _ fact240 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact952 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic31 _ _ fact241 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact953 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic31 _ _ fact242 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact954 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic28 _ _ fact243 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact955 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic36 _ _ _ fact244 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact956 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic31 _ _ fact245 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact957 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic31 _ _ fact246 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact958 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic33 _ _ fact247 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact959 : ¬(CompactSpace (sp48)) :=
  propLogic31 _ _ fact248 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact960 : LocallyCompactSpace (sp48) :=
  propLogic33 _ _ fact249 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact961 : ¬(PrespectralSpace (sp48)) :=
  propLogic31 _ _ fact250 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact962 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic33 _ _ fact251 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact963 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic31 _ _ fact252 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact964 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2090 : Nonempty (sp69) := condition262
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact965 : ¬(Finite (sp48)) :=
  propLogic31 _ _ fact254 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact966 : ¬(Countable (sp48)) :=
  propLogic31 _ _ fact255 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact967 : FirstCountableTopology (sp48) :=
  propLogic33 _ _ fact256 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact968 : ¬(SecondCountableTopology (sp48)) :=
  propLogic31 _ _ fact257 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact969 : BaireSpace (sp48) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact970 : T0Space (sp48) :=
  propLogic33 _ _ fact259 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact971 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic34 _ _ _ Shared03.fact213 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact972 : ¬(T1Space (sp62)) :=
  propLogic34 _ _ _ Shared03.fact411 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact973 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic34 _ _ _ Shared03.fact409 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact974 : ¬(T2Space (sp62)) :=
  propLogic34 _ _ _ Shared03.fact412 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact975 : TopologyByExample.DSpace (sp62) :=
  propLogic56 _ _ _ Shared03.fact352 Shared03.fact400 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact976 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic56 _ _ _ Shared03.fact360 Shared03.fact402 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact977 : TopologyByExample.SoberSpace (sp62) :=
  propLogic56 _ _ _ Shared03.fact358 Shared03.fact401 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact978 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic29 _ _ _ Shared03.fact330 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact979 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic29 _ _ _ Shared03.fact356 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact980 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic29 _ _ _ Shared03.fact337 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact981 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic29 _ _ _ Shared03.fact344 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact982 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic56 _ _ _ Shared03.fact348 Shared03.fact168 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact983 : ¬(CompactSpace (sp62)) :=
  propLogic29 _ _ _ Shared03.fact346 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact984 : LocallyCompactSpace (sp62) :=
  propLogic56 _ _ _ Shared03.fact347 Shared03.fact167 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact985 : ¬(PrespectralSpace (sp62)) :=
  propLogic29 _ _ _ Shared03.fact336 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact986 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic56 _ _ _ Shared03.fact345 Shared03.fact404 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact987 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic29 _ _ _ Shared03.fact355 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact988 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic29 _ _ _ Shared03.fact335 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact989 : ¬(Finite (sp62)) :=
  propLogic29 _ _ _ Shared03.fact353 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact990 : ¬(Countable (sp62)) :=
  propLogic29 _ _ _ Shared03.fact351 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact991 : FirstCountableTopology (sp62) :=
  propLogic56 _ _ _ Shared03.fact354 Shared03.fact408 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact992 : ¬(SecondCountableTopology (sp62)) :=
  propLogic29 _ _ _ Shared03.fact357 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact993 : BaireSpace (sp62) :=
  propLogic56 _ _ _ Shared03.fact342 Shared03.fact403 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact994 : T0Space (sp62) :=
  propLogic56 _ _ _ Shared03.fact359 Shared03.fact219 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact995 : TopologyByExample.TDSpace (sp66) :=
  propLogic20 _ _ Shared03.fact343 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact996 : ¬(T1Space (sp66)) :=
  have _h2155 : Nonempty TopologyByExample.LongRay := condition261
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact997 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h2158 : Nonempty TopologyByExample.LongRay := condition261
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact998 : ¬(T2Space (sp66)) :=
  have _h2161 : Nonempty TopologyByExample.LongRay := condition261
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact999 : TopologyByExample.DSpace (sp66) :=
  propLogic20 _ _ Shared03.fact352 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1000 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic20 _ _ Shared03.fact360 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1001 : TopologyByExample.SoberSpace (sp66) :=
  propLogic20 _ _ Shared03.fact358 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1002 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic16 _ _ Shared03.fact330 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1003 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic104 _ _ _ Shared03.fact356 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1004 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic15 _ _ Shared03.fact337 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1005 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic15 _ _ Shared03.fact344 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1006 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic20 _ _ Shared03.fact348 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1007 : ¬(CompactSpace (sp66)) :=
  propLogic15 _ _ Shared03.fact346 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1008 : LocallyCompactSpace (sp66) :=
  propLogic20 _ _ Shared03.fact347 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1009 : ¬(PrespectralSpace (sp66)) :=
  propLogic15 _ _ Shared03.fact336 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1010 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic20 _ _ Shared03.fact345 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1011 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic15 _ _ Shared03.fact355 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1012 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h2190 : Nonempty TopologyByExample.LongRay := condition261
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1013 : ¬(Finite (sp66)) :=
  propLogic15 _ _ Shared03.fact353 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1014 : ¬(Countable (sp66)) :=
  propLogic15 _ _ Shared03.fact351 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1015 : FirstCountableTopology (sp66) :=
  propLogic20 _ _ Shared03.fact354 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1016 : ¬(SecondCountableTopology (sp66)) :=
  propLogic15 _ _ Shared03.fact357 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1017 : BaireSpace (sp66) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1018 : T0Space (sp66) :=
  propLogic20 _ _ Shared03.fact359 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1019 : TopologyByExample.TDSpace (sp67) :=
  propLogic33 _ _ Shared03.fact343 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1020 : ¬(T1Space (sp67)) :=
  have _h2207 : Nonempty TopologyByExample.LongRay := condition261
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1021 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h2210 : Nonempty TopologyByExample.LongRay := condition261
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1022 : ¬(T2Space (sp67)) :=
  have _h2213 : Nonempty TopologyByExample.LongRay := condition261
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1023 : TopologyByExample.DSpace (sp67) :=
  propLogic33 _ _ Shared03.fact352 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1024 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic33 _ _ Shared03.fact360 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1025 : TopologyByExample.SoberSpace (sp67) :=
  propLogic33 _ _ Shared03.fact358 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1026 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic31 _ _ Shared03.fact330 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1027 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic31 _ _ Shared03.fact356 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1028 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic31 _ _ Shared03.fact337 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1029 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic31 _ _ Shared03.fact344 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1030 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic33 _ _ Shared03.fact348 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1031 : CompactSpace (sp67) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1032 : LocallyCompactSpace (sp67) :=
  propLogic33 _ _ Shared03.fact347 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1033 : ¬(PrespectralSpace (sp67)) :=
  propLogic31 _ _ Shared03.fact336 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1034 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic33 _ _ Shared03.fact345 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1035 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic31 _ _ Shared03.fact355 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1036 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h2242 : Nonempty TopologyByExample.LongRay := condition261
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1037 : ¬(Finite (sp67)) :=
  propLogic31 _ _ Shared03.fact353 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1038 : ¬(Countable (sp67)) :=
  propLogic31 _ _ Shared03.fact351 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1039 : FirstCountableTopology (sp67) :=
  propLogic33 _ _ Shared03.fact354 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1040 : ¬(SecondCountableTopology (sp67)) :=
  propLogic31 _ _ Shared03.fact357 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1041 : BaireSpace (sp67) :=
  propLogic33 _ _ Shared03.fact342 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1042 : T0Space (sp67) :=
  propLogic33 _ _ Shared03.fact359 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1043 : TopologyByExample.TDSpace (sp25) :=
  propLogic72 _ _ _ Shared03.fact291 Shared03.fact927 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1044 : ¬(T1Space (sp25)) :=
  propLogic37 _ _ _ Shared03.fact930 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1045 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic37 _ _ _ Shared03.fact918 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1046 : ¬(T2Space (sp25)) :=
  propLogic37 _ _ _ Shared03.fact931 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1047 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic37 _ _ _ Shared03.fact914 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1048 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic37 _ _ _ Shared03.fact932 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1049 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic37 _ _ _ Shared03.fact925 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1050 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic39 _ _ _ Shared03.fact264 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1051 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact292 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1052 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact270 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1053 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact269 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1054 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact281 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1055 : ¬(CompactSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact276 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1056 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact268 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1057 : ¬(PrespectralSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact277 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1058 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic37 _ _ _ Shared03.fact912 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1059 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact290 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1060 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic39 _ _ _ Shared03.fact295 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1061 : ¬(Finite (sp25)) :=
  propLogic39 _ _ _ Shared03.fact287 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1062 : ¬(Countable (sp25)) :=
  propLogic39 _ _ _ Shared03.fact284 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1063 : FirstCountableTopology (sp25) :=
  propLogic72 _ _ _ Shared03.fact289 Shared03.fact917 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1064 : SecondCountableTopology (sp25) :=
  propLogic72 _ _ _ Shared03.fact288 Shared03.fact921 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1065 : BaireSpace (sp25) :=
  propLogic72 _ _ _ Shared03.fact271 Shared03.fact911 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1066 : T0Space (sp25) :=
  propLogic72 _ _ _ Shared03.fact293 Shared03.fact928 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1067 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic37 _ _ _ Shared01.fact941 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1068 : ¬(T1Space (sp33)) :=
  propLogic37 _ _ _ Shared01.fact944 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1069 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic37 _ _ _ Shared01.fact932 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1070 : ¬(T2Space (sp33)) :=
  propLogic37 _ _ _ Shared01.fact946 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1071 : TopologyByExample.DSpace (sp33) :=
  propLogic72 _ _ _ Shared03.fact285 Shared01.fact926 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1072 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic72 _ _ _ Shared03.fact294 Shared01.fact948 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1073 : TopologyByExample.SoberSpace (sp33) :=
  propLogic72 _ _ _ Shared03.fact280 Shared01.fact940 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1074 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic39 _ _ _ Shared03.fact264 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1075 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic39 _ _ _ Shared03.fact292 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1076 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic39 _ _ _ Shared03.fact270 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1077 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic39 _ _ _ Shared03.fact269 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1078 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic39 _ _ _ Shared03.fact281 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1079 : ¬(CompactSpace (sp33)) :=
  propLogic39 _ _ _ Shared03.fact276 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1080 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic39 _ _ _ Shared03.fact268 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1081 : ¬(PrespectralSpace (sp33)) :=
  propLogic39 _ _ _ Shared03.fact277 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1082 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic37 _ _ _ Shared01.fact913 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1083 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic39 _ _ _ Shared03.fact290 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1084 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic39 _ _ _ Shared03.fact295 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1085 : ¬(Finite (sp33)) :=
  propLogic39 _ _ _ Shared03.fact287 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1086 : ¬(Countable (sp33)) :=
  propLogic39 _ _ _ Shared03.fact284 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1087 : FirstCountableTopology (sp33) :=
  propLogic72 _ _ _ Shared03.fact289 Shared01.fact930 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1088 : SecondCountableTopology (sp33) :=
  propLogic72 _ _ _ Shared03.fact288 Shared01.fact938 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1089 : BaireSpace (sp33) :=
  propLogic72 _ _ _ Shared03.fact271 Shared01.fact906 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1090 : T0Space (sp33) :=
  propLogic72 _ _ _ Shared03.fact293 Shared01.fact943 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1091 : TopologyByExample.TDSpace (sp6) :=
  propLogic33 _ _ fact1043 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1092 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2357 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1093 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2358 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1092
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2358
  have h2359 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition386
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2359
  have h2356 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1094 : Nonempty (sp25) := by
  have h2360 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1093
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2360
  have h2355 : Nonempty (sp25) := inferInstance
  exact h2355
private theorem fact1095 : ¬(T1Space (sp6)) :=
  have _h2361 : Nonempty (sp25) := condition1094
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact1096 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2364 : Nonempty (sp25) := condition1094
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact1097 : ¬(T2Space (sp6)) :=
  have _h2367 : Nonempty (sp25) := condition1094
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact1098 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic31 _ _ fact1047 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact1099 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic31 _ _ fact1048 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact1100 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic31 _ _ fact1049 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact1101 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic31 _ _ fact1050 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact1102 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic31 _ _ fact1051 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact1103 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic31 _ _ fact1052 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact1104 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic31 _ _ fact1053 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact1105 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic31 _ _ fact1054 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact1106 : CompactSpace (sp6) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact1107 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic31 _ _ fact1056 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact1108 : ¬(PrespectralSpace (sp6)) :=
  propLogic31 _ _ fact1057 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact1109 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic31 _ _ fact1058 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact1110 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic31 _ _ fact1059 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact1111 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2396 : Nonempty (sp25) := condition1094
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1112 : ¬(Finite (sp6)) :=
  propLogic31 _ _ fact1061 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact1113 : ¬(Countable (sp6)) :=
  propLogic31 _ _ fact1062 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact1114 : FirstCountableTopology (sp6) :=
  propLogic33 _ _ fact1063 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact1115 : SecondCountableTopology (sp6) :=
  propLogic33 _ _ fact1064 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact1116 : BaireSpace (sp6) :=
  propLogic33 _ _ fact1065 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact1117 : T0Space (sp6) :=
  propLogic33 _ _ fact1066 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact1118 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic31 _ _ fact1067 («conditional_rule.open-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1119 : Nonempty TopologyByExample.Telophase := by
  have h2415 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1120 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2416 : Nonempty TopologyByExample.Telophase := condition1119
  let : Nonempty TopologyByExample.Telophase := h2416
  have h2417 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  let : Nonempty TopologyByExample.NatTopScottSpace := h2417
  have h2414 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1121 : Nonempty (sp33) := by
  have h2418 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1120
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2418
  have h2413 : Nonempty (sp33) := inferInstance
  exact h2413
private theorem fact1122 : ¬(T1Space (sp12)) :=
  have _h2419 : Nonempty (sp33) := condition1121
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact1123 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2422 : Nonempty (sp33) := condition1121
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact1124 : ¬(T2Space (sp12)) :=
  have _h2425 : Nonempty (sp33) := condition1121
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact1125 : TopologyByExample.DSpace (sp12) :=
  propLogic33 _ _ fact1071 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact1126 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic33 _ _ fact1072 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact1127 : TopologyByExample.SoberSpace (sp12) :=
  propLogic33 _ _ fact1073 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact1128 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic31 _ _ fact1074 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact1129 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic31 _ _ fact1075 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact1130 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic31 _ _ fact1076 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact1131 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic31 _ _ fact1077 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact1132 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic31 _ _ fact1078 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact1133 : CompactSpace (sp12) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact1134 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic31 _ _ fact1080 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact1135 : ¬(PrespectralSpace (sp12)) :=
  propLogic31 _ _ fact1081 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact1136 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic31 _ _ fact1082 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact1137 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic31 _ _ fact1083 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact1138 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2454 : Nonempty (sp33) := condition1121
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1139 : ¬(Finite (sp12)) :=
  propLogic31 _ _ fact1085 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact1140 : ¬(Countable (sp12)) :=
  propLogic31 _ _ fact1086 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact1141 : FirstCountableTopology (sp12) :=
  propLogic33 _ _ fact1087 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact1142 : SecondCountableTopology (sp12) :=
  propLogic33 _ _ fact1088 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact1143 : BaireSpace (sp12) :=
  propLogic33 _ _ fact1089 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact1144 : T0Space (sp12) :=
  propLogic33 _ _ fact1090 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact1145 : TopologyByExample.TDSpace (sp27) :=
  propLogic33 _ _ Shared02.fact1066 («conditional_rule.closed-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1146 : Nonempty (sp53) := by
  have h2472 : Nonempty (sp71) := condition24
  let : Nonempty (sp71) := h2472
  have h2473 : Nonempty TopologyByExample.NatUpperSpace := condition25
  let : Nonempty TopologyByExample.NatUpperSpace := h2473
  have h2471 : Nonempty (sp53) := inferInstance
  exact h2471
private theorem fact1147 : ¬(T1Space (sp27)) :=
  have _h2474 : Nonempty (sp53) := condition1146
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1148 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h2477 : Nonempty (sp53) := condition1146
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1149 : ¬(T2Space (sp27)) :=
  have _h2480 : Nonempty (sp53) := condition1146
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1150 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic31 _ _ Shared02.fact1059 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1151 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic31 _ _ fact30 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1152 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic31 _ _ fact32 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1153 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic28 _ _ fact286 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1154 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic36 _ _ _ fact287 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1155 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic31 _ _ fact288 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1156 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic31 _ _ fact289 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1157 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic33 _ _ Shared02.fact1056 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1158 : ¬(CompactSpace (sp27)) :=
  propLogic31 _ _ fact52 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1159 : LocallyCompactSpace (sp27) :=
  propLogic33 _ _ fact56 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1160 : ¬(PrespectralSpace (sp27)) :=
  propLogic31 _ _ fact290 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1161 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic31 _ _ fact59 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1162 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic31 _ _ fact291 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1163 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h2509 : Nonempty (sp53) := condition1146
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1164 : ¬(Finite (sp27)) :=
  propLogic31 _ _ fact293 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1165 : ¬(Countable (sp27)) :=
  propLogic31 _ _ fact294 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1166 : FirstCountableTopology (sp27) :=
  propLogic33 _ _ fact296 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1167 : SecondCountableTopology (sp27) :=
  propLogic33 _ _ fact298 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1168 : BaireSpace (sp27) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1169 : T0Space (sp27) :=
  propLogic33 _ _ Shared02.fact1071 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1170 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic31 _ _ fact299 («conditional_rule.closed-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1171 : Nonempty (sp31) := by
  have h2527 : Nonempty (sp71) := condition24
  let : Nonempty (sp71) := h2527
  have h2526 : Nonempty (sp31) := inferInstance
  exact h2526
private theorem fact1172 : ¬(T1Space (sp9)) :=
  have _h2528 : Nonempty (sp31) := condition1171
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1173 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h2531 : Nonempty (sp31) := condition1171
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1174 : ¬(T2Space (sp9)) :=
  have _h2534 : Nonempty (sp31) := condition1171
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1175 : TopologyByExample.DSpace (sp9) :=
  propLogic33 _ _ fact303 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1176 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic31 _ _ fact304 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1177 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic31 _ _ fact305 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1178 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic28 _ _ fact306 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1179 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic36 _ _ _ fact307 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1180 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic31 _ _ fact308 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1181 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic31 _ _ fact309 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1182 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic33 _ _ fact310 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1183 : ¬(CompactSpace (sp9)) :=
  propLogic31 _ _ fact311 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1184 : LocallyCompactSpace (sp9) :=
  propLogic33 _ _ fact312 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1185 : ¬(PrespectralSpace (sp9)) :=
  propLogic31 _ _ fact313 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1186 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic31 _ _ fact314 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1187 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic31 _ _ fact315 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1188 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h2563 : Nonempty (sp31) := condition1171
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1189 : ¬(Finite (sp9)) :=
  propLogic31 _ _ fact317 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1190 : ¬(Countable (sp9)) :=
  propLogic31 _ _ fact318 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1191 : FirstCountableTopology (sp9) :=
  propLogic33 _ _ fact319 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1192 : SecondCountableTopology (sp9) :=
  propLogic33 _ _ fact320 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1193 : BaireSpace (sp9) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1194 : T0Space (sp9) :=
  propLogic33 _ _ fact322 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1195 : ¬(TopologyByExample.TDSpace (sp51)) :=
  have _h2578 : Nonempty (sp71) := condition24
  have _h2579 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  propLogic34 _ _ _ Shared03.fact213 («conditional_rule.product-t-d» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1196 : ¬(T1Space (sp51)) :=
  have _h2582 : Nonempty (sp71) := condition24
  have _h2583 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  propLogic34 _ _ _ Shared03.fact411 («conditional_rule.product-t1» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1197 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h2586 : Nonempty (sp71) := condition24
  have _h2587 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  propLogic57 _ _ _ Shared03.fact317 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1198 : ¬(T2Space (sp51)) :=
  have _h2590 : Nonempty (sp71) := condition24
  have _h2591 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  propLogic29 _ _ _ Shared03.fact321 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1199 : TopologyByExample.DSpace (sp51) :=
  propLogic6 _ _ _ Shared03.fact314 Shared03.fact400 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1200 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic6 _ _ _ Shared03.fact322 Shared03.fact402 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1201 : TopologyByExample.SoberSpace (sp51) :=
  propLogic6 _ _ _ Shared03.fact319 Shared03.fact401 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1202 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h2600 : Nonempty (sp71) := condition24
  have _h2601 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  propLogic29 _ _ _ Shared03.fact298 («conditional_rule.product-alexandrov» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1203 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h2604 : Nonempty (sp71) := condition24
  have _h2605 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  propLogic35 _ _ _ _ _ Shared03.fact318 («conditional_rule.product-scott-transfers» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1204 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h2608 : Nonempty (sp71) := condition24
  have _h2609 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  propLogic29 _ _ _ Shared03.fact297 («conditional_rule.product-b-space» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1205 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h2612 : Nonempty (sp71) := condition24
  have _h2613 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  propLogic29 _ _ _ Shared03.fact303 («conditional_rule.product-c-space» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1206 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic6 _ _ _ Shared03.fact311 Shared03.fact168 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1207 : ¬(CompactSpace (sp51)) :=
  have _h2618 : Nonempty (sp71) := condition24
  have _h2619 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  propLogic29 _ _ _ Shared03.fact307 («conditional_rule.product-compact» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1208 : LocallyCompactSpace (sp51) :=
  propLogic6 _ _ _ Shared03.fact310 Shared03.fact167 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1209 : ¬(PrespectralSpace (sp51)) :=
  have _h2624 : Nonempty (sp71) := condition24
  have _h2625 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  propLogic29 _ _ _ Shared03.fact296 («conditional_rule.product-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1210 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h2628 : Nonempty (sp71) := condition24
  have _h2629 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  propLogic60 _ _ _ _ _ Shared03.fact304 («conditional_rule.product-coherent-transfers» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1211 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h2632 : Nonempty (sp71) := condition24
  have _h2633 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  propLogic29 _ _ _ Shared03.fact315 («conditional_rule.product-noetherian» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1212 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h2636 : Nonempty (sp71) := condition24
  have _h2637 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  propLogic29 _ _ _ Shared03.fact323 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1213 : ¬(Finite (sp51)) :=
  have _h2640 : Nonempty (sp71) := condition24
  have _h2641 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  propLogic29 _ _ _ Shared03.fact316 («conditional_rule.product-finite» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1214 : ¬(Countable (sp51)) :=
  have _h2644 : Nonempty (sp71) := condition24
  have _h2645 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  propLogic29 _ _ _ Shared03.fact313 («conditional_rule.product-countable» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1215 : FirstCountableTopology (sp51) :=
  propLogic6 _ _ _ fact295 Shared03.fact408 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1216 : SecondCountableTopology (sp51) :=
  propLogic6 _ _ _ fact297 Shared03.fact407 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1217 : BaireSpace (sp51) :=
  have _h2652 : Nonempty (sp71) := condition24
  have _h2653 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  propLogic61 _ _ _ _ _ _ _ Shared03.fact300 Shared03.fact167 Shared03.fact402 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1218 : T0Space (sp51) :=
  propLogic6 _ _ _ Shared03.fact320 Shared03.fact219 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1219 : TopologyByExample.TDSpace (sp56) :=
  propLogic20 _ _ Shared03.fact302 («conditional_rule.closed-extension-t-d» (X := (sp71)))
private theorem fact1220 : ¬(T1Space (sp56)) :=
  have _h2660 : Nonempty (sp71) := condition24
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp71)))
private theorem fact1221 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2663 : Nonempty (sp71) := condition24
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp71)))
private theorem fact1222 : ¬(T2Space (sp56)) :=
  have _h2666 : Nonempty (sp71) := condition24
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp71)))
private theorem fact1223 : TopologyByExample.DSpace (sp56) :=
  propLogic20 _ _ Shared03.fact314 («conditional_rule.closed-extension-d-space» (X := (sp71)))
private theorem fact1224 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic20 _ _ Shared03.fact322 («conditional_rule.closed-extension-well-filtered» (X := (sp71)))
private theorem fact1225 : TopologyByExample.SoberSpace (sp56) :=
  propLogic20 _ _ Shared03.fact319 («conditional_rule.closed-extension-sober» (X := (sp71)))
private theorem fact1226 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic16 _ _ Shared03.fact298 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp71)))
private theorem fact1227 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic104 _ _ _ Shared03.fact318 («conditional_rule.closed-extension-scott» (X := (sp71)))
private theorem fact1228 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic15 _ _ Shared03.fact297 («conditional_rule.closed-extension-b-space» (X := (sp71)))
private theorem fact1229 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic15 _ _ Shared03.fact303 («conditional_rule.closed-extension-c-space» (X := (sp71)))
private theorem fact1230 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic20 _ _ Shared03.fact311 («conditional_rule.closed-extension-core-compact» (X := (sp71)))
private theorem fact1231 : ¬(CompactSpace (sp56)) :=
  propLogic15 _ _ Shared03.fact307 («conditional_rule.closed-extension-compact» (X := (sp71)))
private theorem fact1232 : LocallyCompactSpace (sp56) :=
  propLogic20 _ _ Shared03.fact310 («conditional_rule.closed-extension-locally-compact» (X := (sp71)))
private theorem fact1233 : ¬(PrespectralSpace (sp56)) :=
  propLogic15 _ _ Shared03.fact296 («conditional_rule.closed-extension-compact-open-basis» (X := (sp71)))
private theorem fact1234 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic15 _ _ Shared03.fact304 («conditional_rule.closed-extension-coherent» (X := (sp71)))
private theorem fact1235 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic15 _ _ Shared03.fact315 («conditional_rule.closed-extension-noetherian» (X := (sp71)))
private theorem fact1236 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2695 : Nonempty (sp71) := condition24
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact1237 : ¬(Finite (sp56)) :=
  propLogic15 _ _ Shared03.fact316 («conditional_rule.closed-extension-finite» (X := (sp71)))
private theorem fact1238 : ¬(Countable (sp56)) :=
  propLogic15 _ _ Shared03.fact313 («conditional_rule.closed-extension-countable» (X := (sp71)))
private theorem fact1239 : FirstCountableTopology (sp56) :=
  propLogic20 _ _ fact295 («conditional_rule.closed-extension-first-countable» (X := (sp71)))
private theorem fact1240 : SecondCountableTopology (sp56) :=
  propLogic20 _ _ fact297 («conditional_rule.closed-extension-second-countable» (X := (sp71)))
private theorem fact1241 : BaireSpace (sp56) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp71)))
private theorem fact1242 : T0Space (sp56) :=
  propLogic20 _ _ Shared03.fact320 («conditional_rule.closed-extension-t0» (X := (sp71)))
private theorem fact1243 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic31 _ _ fact371 («conditional_rule.closed-extension-t-d» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1244 : Nonempty (sp8) := by
  have h2713 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition489
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2713
  have h2712 : Nonempty (sp8) := inferInstance
  exact h2712
private theorem fact1245 : ¬(T1Space (sp1)) :=
  have _h2714 : Nonempty (sp8) := condition1244
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp8)))
private theorem fact1246 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h2717 : Nonempty (sp8) := condition1244
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp8)))
private theorem fact1247 : ¬(T2Space (sp1)) :=
  have _h2720 : Nonempty (sp8) := condition1244
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp8)))
private theorem fact1248 : TopologyByExample.DSpace (sp1) :=
  propLogic33 _ _ fact376 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1249 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic31 _ _ fact377 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1250 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic31 _ _ fact378 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1251 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic28 _ _ fact379 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1252 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic36 _ _ _ fact380 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1253 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic31 _ _ fact381 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1254 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic31 _ _ fact382 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1255 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic33 _ _ fact384 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1256 : ¬(CompactSpace (sp1)) :=
  propLogic31 _ _ fact388 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1257 : LocallyCompactSpace (sp1) :=
  propLogic33 _ _ fact390 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1258 : PrespectralSpace (sp1) :=
  propLogic33 _ _ fact392 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1259 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic31 _ _ fact394 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1260 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic31 _ _ fact396 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1261 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h2749 : Nonempty (sp8) := condition1244
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact1262 : ¬(Finite (sp1)) :=
  propLogic31 _ _ fact398 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1263 : ¬(Countable (sp1)) :=
  propLogic31 _ _ fact400 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1264 : FirstCountableTopology (sp1) :=
  propLogic33 _ _ fact402 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1265 : SecondCountableTopology (sp1) :=
  propLogic33 _ _ fact404 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1266 : BaireSpace (sp1) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1267 : T0Space (sp1) :=
  propLogic33 _ _ fact407 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1268 : TopologyByExample.TDSpace (sp11) :=
  propLogic33 _ _ fact408 («conditional_rule.closed-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1269 : Nonempty (sp34) := by
  have h2767 : Nonempty TopologyByExample.KhalimskyLine := condition385
  let : Nonempty TopologyByExample.KhalimskyLine := h2767
  have h2766 : Nonempty (sp34) := inferInstance
  exact h2766
private theorem fact1270 : ¬(T1Space (sp11)) :=
  have _h2768 : Nonempty (sp34) := condition1269
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact1271 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2771 : Nonempty (sp34) := condition1269
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact1272 : ¬(T2Space (sp11)) :=
  have _h2774 : Nonempty (sp34) := condition1269
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact1273 : TopologyByExample.DSpace (sp11) :=
  propLogic33 _ _ fact412 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1274 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic31 _ _ fact413 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1275 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic31 _ _ fact414 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1276 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic28 _ _ fact415 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1277 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic36 _ _ _ fact416 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1278 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic31 _ _ fact417 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1279 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic31 _ _ fact418 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1280 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic33 _ _ fact419 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1281 : ¬(CompactSpace (sp11)) :=
  propLogic31 _ _ fact420 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1282 : LocallyCompactSpace (sp11) :=
  propLogic33 _ _ fact421 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1283 : PrespectralSpace (sp11) :=
  propLogic33 _ _ fact422 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1284 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic31 _ _ fact423 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1285 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic31 _ _ fact424 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1286 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2803 : Nonempty (sp34) := condition1269
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1287 : ¬(Finite (sp11)) :=
  propLogic31 _ _ fact426 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1288 : ¬(Countable (sp11)) :=
  propLogic31 _ _ fact427 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1289 : FirstCountableTopology (sp11) :=
  propLogic33 _ _ fact428 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1290 : SecondCountableTopology (sp11) :=
  propLogic33 _ _ fact429 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1291 : BaireSpace (sp11) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1292 : T0Space (sp11) :=
  propLogic33 _ _ fact431 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1293 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic27 _ _ _ Shared03.fact213 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1294 : ¬(T1Space (sp24)) :=
  propLogic27 _ _ _ Shared03.fact411 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1295 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic27 _ _ _ Shared03.fact409 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1296 : ¬(T2Space (sp24)) :=
  propLogic27 _ _ _ Shared03.fact412 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1297 : TopologyByExample.DSpace (sp24) :=
  propLogic32 _ _ _ Shared03.fact400 fact375 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1298 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic40 _ _ _ Shared01.fact347 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1299 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic32 _ _ _ Shared03.fact402 fact1298 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1300 : TopologyByExample.SoberSpace (sp52) :=
  propLogic40 _ _ _ Shared01.fact341 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1301 : TopologyByExample.SoberSpace (sp24) :=
  propLogic32 _ _ _ Shared03.fact401 fact1300 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1302 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic27 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1303 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h2839 : Nonempty TopologyByExample.KhalimskyLine := condition385
  have _h2840 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition386
  propLogic42 _ _ _ _ _ Shared03.fact47 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1304 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic30 _ _ _ fact1303 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1305 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h2845 : Nonempty TopologyByExample.KhalimskyLine := condition385
  have _h2846 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition386
  propLogic37 _ _ _ Shared03.fact31 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1306 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic30 _ _ _ fact1305 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1307 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h2851 : Nonempty TopologyByExample.KhalimskyLine := condition385
  have _h2852 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition386
  propLogic37 _ _ _ Shared03.fact30 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1308 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic30 _ _ _ fact1307 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1309 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic32 _ _ _ Shared03.fact168 fact383 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1310 : ¬(CompactSpace (sp24)) :=
  propLogic30 _ _ _ fact387 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1311 : LocallyCompactSpace (sp24) :=
  propLogic32 _ _ _ Shared03.fact167 fact389 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1312 : PrespectralSpace (sp24) :=
  propLogic32 _ _ _ Shared03.fact405 fact391 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1313 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic30 _ _ _ fact393 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1314 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic30 _ _ _ fact395 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1315 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic27 _ _ _ Shared03.fact414 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1316 : ¬(Finite (sp24)) :=
  propLogic27 _ _ _ Shared03.fact406 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1317 : ¬(Countable (sp24)) :=
  propLogic30 _ _ _ fact399 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1318 : FirstCountableTopology (sp24) :=
  propLogic32 _ _ _ Shared03.fact408 fact401 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1319 : SecondCountableTopology (sp24) :=
  propLogic32 _ _ _ Shared03.fact407 fact403 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1320 : BaireSpace (sp52) :=
  have _h2879 : Nonempty TopologyByExample.KhalimskyLine := condition385
  have _h2880 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition386
  propLogic89 _ _ _ _ _ _ _ Shared02.fact994 Shared03.fact33 Shared03.fact35 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1321 : BaireSpace (sp24) :=
  propLogic32 _ _ _ Shared03.fact403 fact1320 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1322 : T0Space (sp24) :=
  propLogic32 _ _ _ Shared03.fact219 fact406 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1323 : TopologyByExample.TDSpace (sp52) :=
  propLogic40 _ _ _ Shared01.fact343 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1324 : ¬(T1Space (sp52)) :=
  have _h2888 : Nonempty TopologyByExample.KhalimskyLine := condition385
  have _h2889 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition386
  propLogic39 _ _ _ Shared02.fact1038 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1325 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h2892 : Nonempty TopologyByExample.KhalimskyLine := condition385
  have _h2893 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition386
  propLogic68 _ _ _ Shared03.fact45 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1326 : ¬(T2Space (sp52)) :=
  have _h2896 : Nonempty TopologyByExample.KhalimskyLine := condition385
  have _h2897 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition386
  propLogic37 _ _ _ Shared03.fact50 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1327 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h2900 : Nonempty TopologyByExample.KhalimskyLine := condition385
  have _h2901 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition386
  propLogic37 _ _ _ Shared03.fact29 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1328 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2904 : Nonempty TopologyByExample.KhalimskyLine := condition385
  have _h2905 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition386
  propLogic37 _ _ _ Shared03.fact27 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1329 : ¬(Finite (sp52)) :=
  have _h2908 : Nonempty TopologyByExample.KhalimskyLine := condition385
  have _h2909 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition386
  propLogic37 _ _ _ Shared03.fact42 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1330 : TopologyByExample.TDSpace (sp59) :=
  propLogic56 _ _ _ Shared03.fact291 Shared03.fact926 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1331 : ¬(T1Space (sp59)) :=
  propLogic34 _ _ _ Shared03.fact929 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1332 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic34 _ _ _ Shared03.fact1197 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1333 : ¬(T2Space (sp59)) :=
  propLogic34 _ _ _ Shared03.fact1204 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1334 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic34 _ _ _ Shared03.fact913 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1335 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic34 _ _ _ Shared03.fact923 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1336 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic34 _ _ _ Shared03.fact924 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1337 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic29 _ _ _ Shared03.fact264 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1338 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact292 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1339 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact270 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1340 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact269 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1341 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact281 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1342 : ¬(CompactSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact276 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1343 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact268 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1344 : ¬(PrespectralSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact277 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1345 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic56 _ _ _ Shared03.fact273 Shared03.fact1143 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1346 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact290 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1347 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact295 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1348 : ¬(Finite (sp59)) :=
  propLogic29 _ _ _ Shared03.fact287 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1349 : ¬(Countable (sp59)) :=
  propLogic29 _ _ _ Shared03.fact284 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1350 : FirstCountableTopology (sp59) :=
  propLogic56 _ _ _ Shared03.fact289 Shared03.fact916 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1351 : SecondCountableTopology (sp59) :=
  propLogic56 _ _ _ Shared03.fact288 Shared03.fact920 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1352 : BaireSpace (sp59) :=
  propLogic56 _ _ _ Shared03.fact271 Shared03.fact909 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1353 : T0Space (sp59) :=
  propLogic56 _ _ _ Shared03.fact293 Shared03.fact922 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1354 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic31 _ _ Shared03.fact636 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1355 : ¬(T1Space (sp18)) :=
  have _h2962 : Nonempty (sp42) := condition490
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1356 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2965 : Nonempty (sp42) := condition490
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1357 : ¬(T2Space (sp18)) :=
  have _h2968 : Nonempty (sp42) := condition490
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1358 : TopologyByExample.DSpace (sp18) :=
  propLogic33 _ _ Shared03.fact611 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1359 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic31 _ _ Shared03.fact643 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1360 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic31 _ _ Shared03.fact633 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1361 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic28 _ _ Shared03.fact590 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1362 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic36 _ _ _ Shared03.fact624 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1363 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic31 _ _ Shared03.fact592 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1364 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic31 _ _ Shared03.fact594 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1365 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic31 _ _ Shared03.fact604 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1366 : ¬(CompactSpace (sp18)) :=
  propLogic31 _ _ fact459 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1367 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic31 _ _ Shared03.fact620 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1368 : ¬(PrespectralSpace (sp18)) :=
  propLogic31 _ _ Shared03.fact602 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1369 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic33 _ _ Shared03.fact599 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1370 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic31 _ _ Shared03.fact622 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1371 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2997 : Nonempty (sp42) := condition490
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1372 : ¬(Finite (sp18)) :=
  propLogic31 _ _ Shared03.fact613 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1373 : ¬(Countable (sp18)) :=
  propLogic31 _ _ Shared03.fact606 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1374 : FirstCountableTopology (sp18) :=
  propLogic33 _ _ Shared03.fact618 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1375 : SecondCountableTopology (sp18) :=
  propLogic33 _ _ Shared03.fact627 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1376 : BaireSpace (sp18) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1377 : T0Space (sp18) :=
  propLogic33 _ _ Shared03.fact640 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1378 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic34 _ _ _ Shared03.fact213 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1379 : ¬(T1Space (sp61)) :=
  propLogic34 _ _ _ Shared03.fact411 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1380 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic34 _ _ _ Shared03.fact409 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1381 : ¬(T2Space (sp61)) :=
  propLogic34 _ _ _ Shared03.fact412 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1382 : TopologyByExample.DSpace (sp61) :=
  propLogic56 _ _ _ Shared03.fact285 Shared03.fact400 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1383 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic56 _ _ _ Shared03.fact294 Shared03.fact402 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1384 : TopologyByExample.SoberSpace (sp61) :=
  propLogic56 _ _ _ Shared03.fact280 Shared03.fact401 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1385 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic29 _ _ _ Shared03.fact264 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1386 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact292 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1387 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact270 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1388 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact269 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1389 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact281 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1390 : ¬(CompactSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact276 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1391 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact268 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1392 : ¬(PrespectralSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact277 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1393 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic56 _ _ _ Shared03.fact273 Shared03.fact404 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1394 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact290 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1395 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact295 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1396 : ¬(Finite (sp61)) :=
  propLogic29 _ _ _ Shared03.fact287 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1397 : ¬(Countable (sp61)) :=
  propLogic29 _ _ _ Shared03.fact284 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1398 : FirstCountableTopology (sp61) :=
  propLogic56 _ _ _ Shared03.fact289 Shared03.fact408 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1399 : SecondCountableTopology (sp61) :=
  propLogic56 _ _ _ Shared03.fact288 Shared03.fact407 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1400 : BaireSpace (sp61) :=
  propLogic56 _ _ _ Shared03.fact271 Shared03.fact403 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1401 : T0Space (sp61) :=
  propLogic56 _ _ _ Shared03.fact293 Shared03.fact219 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1402 : TopologyByExample.TDSpace (sp30) :=
  propLogic33 _ _ fact1330 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1403 : Nonempty (sp59) := by
  have h3063 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1092
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3063
  have h3062 : Nonempty (sp59) := inferInstance
  exact h3062
private theorem fact1404 : ¬(T1Space (sp30)) :=
  have _h3064 : Nonempty (sp59) := condition1403
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact1405 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3067 : Nonempty (sp59) := condition1403
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact1406 : ¬(T2Space (sp30)) :=
  have _h3070 : Nonempty (sp59) := condition1403
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact1407 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic31 _ _ fact1334 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact1408 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic31 _ _ fact1335 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact1409 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic31 _ _ fact1336 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact1410 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic31 _ _ fact1337 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact1411 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic31 _ _ fact1338 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact1412 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic31 _ _ fact1339 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact1413 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic31 _ _ fact1340 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact1414 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic31 _ _ fact1341 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact1415 : CompactSpace (sp30) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact1416 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic31 _ _ fact1343 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact1417 : ¬(PrespectralSpace (sp30)) :=
  propLogic31 _ _ fact1344 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact1418 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic33 _ _ fact1345 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact1419 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic31 _ _ fact1346 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact1420 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3099 : Nonempty (sp59) := condition1403
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1421 : ¬(Finite (sp30)) :=
  propLogic31 _ _ fact1348 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact1422 : ¬(Countable (sp30)) :=
  propLogic31 _ _ fact1349 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact1423 : FirstCountableTopology (sp30) :=
  propLogic33 _ _ fact1350 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact1424 : SecondCountableTopology (sp30) :=
  propLogic33 _ _ fact1351 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact1425 : BaireSpace (sp30) :=
  propLogic33 _ _ fact1352 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact1426 : T0Space (sp30) :=
  propLogic33 _ _ fact1353 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact1427 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic31 _ _ fact1378 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1428 : Nonempty (sp61) := by
  have h3117 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  let : Nonempty TopologyByExample.NatTopScottSpace := h3117
  have h3116 : Nonempty (sp61) := inferInstance
  exact h3116
private theorem fact1429 : ¬(T1Space (sp35)) :=
  have _h3118 : Nonempty (sp61) := condition1428
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact1430 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h3121 : Nonempty (sp61) := condition1428
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact1431 : ¬(T2Space (sp35)) :=
  have _h3124 : Nonempty (sp61) := condition1428
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact1432 : TopologyByExample.DSpace (sp35) :=
  propLogic33 _ _ fact1382 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact1433 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic33 _ _ fact1383 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact1434 : TopologyByExample.SoberSpace (sp35) :=
  propLogic33 _ _ fact1384 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact1435 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic31 _ _ fact1385 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact1436 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic31 _ _ fact1386 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact1437 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic31 _ _ fact1387 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact1438 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic31 _ _ fact1388 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact1439 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic31 _ _ fact1389 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact1440 : CompactSpace (sp35) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact1441 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic31 _ _ fact1391 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact1442 : ¬(PrespectralSpace (sp35)) :=
  propLogic31 _ _ fact1392 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact1443 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic33 _ _ fact1393 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact1444 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic31 _ _ fact1394 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact1445 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h3153 : Nonempty (sp61) := condition1428
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1446 : ¬(Finite (sp35)) :=
  propLogic31 _ _ fact1396 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact1447 : ¬(Countable (sp35)) :=
  propLogic31 _ _ fact1397 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact1448 : FirstCountableTopology (sp35) :=
  propLogic33 _ _ fact1398 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact1449 : SecondCountableTopology (sp35) :=
  propLogic33 _ _ fact1399 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact1450 : BaireSpace (sp35) :=
  propLogic33 _ _ fact1400 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact1451 : T0Space (sp35) :=
  propLogic33 _ _ fact1401 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact1452 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic31 _ _ fact514 («conditional_rule.closed-extension-t-d» (X := (sp13)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1453 : Nonempty (sp13) := by
  have h3171 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  let : Nonempty TopologyByExample.NatTopScottSpace := h3171
  have h3170 : Nonempty (sp13) := inferInstance
  exact h3170
private theorem fact1454 : ¬(T1Space (sp2)) :=
  have _h3172 : Nonempty (sp13) := condition1453
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp13)))
private theorem fact1455 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h3175 : Nonempty (sp13) := condition1453
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp13)))
private theorem fact1456 : ¬(T2Space (sp2)) :=
  have _h3178 : Nonempty (sp13) := condition1453
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp13)))
private theorem fact1457 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic31 _ _ fact519 («conditional_rule.closed-extension-d-space» (X := (sp13)))
private theorem fact1458 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic31 _ _ fact521 («conditional_rule.closed-extension-well-filtered» (X := (sp13)))
private theorem fact1459 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic31 _ _ fact523 («conditional_rule.closed-extension-sober» (X := (sp13)))
private theorem fact1460 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic28 _ _ fact524 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp13)))
private theorem fact1461 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic36 _ _ _ fact526 («conditional_rule.closed-extension-scott» (X := (sp13)))
private theorem fact1462 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic31 _ _ fact528 («conditional_rule.closed-extension-b-space» (X := (sp13)))
private theorem fact1463 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic31 _ _ fact530 («conditional_rule.closed-extension-c-space» (X := (sp13)))
private theorem fact1464 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic33 _ _ fact532 («conditional_rule.closed-extension-core-compact» (X := (sp13)))
private theorem fact1465 : ¬(CompactSpace (sp2)) :=
  propLogic31 _ _ fact534 («conditional_rule.closed-extension-compact» (X := (sp13)))
private theorem fact1466 : LocallyCompactSpace (sp2) :=
  propLogic33 _ _ fact536 («conditional_rule.closed-extension-locally-compact» (X := (sp13)))
private theorem fact1467 : PrespectralSpace (sp2) :=
  propLogic33 _ _ fact538 («conditional_rule.closed-extension-compact-open-basis» (X := (sp13)))
private theorem fact1468 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic33 _ _ fact540 («conditional_rule.closed-extension-coherent» (X := (sp13)))
private theorem fact1469 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic31 _ _ fact542 («conditional_rule.closed-extension-noetherian» (X := (sp13)))
private theorem fact1470 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h3207 : Nonempty (sp13) := condition1453
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp13)))
private theorem fact1471 : ¬(Finite (sp2)) :=
  propLogic31 _ _ fact544 («conditional_rule.closed-extension-finite» (X := (sp13)))
private theorem fact1472 : Countable (sp2) :=
  propLogic33 _ _ fact546 («conditional_rule.closed-extension-countable» (X := (sp13)))
private theorem fact1473 : FirstCountableTopology (sp2) :=
  propLogic33 _ _ fact548 («conditional_rule.closed-extension-first-countable» (X := (sp13)))
private theorem fact1474 : SecondCountableTopology (sp2) :=
  propLogic33 _ _ fact550 («conditional_rule.closed-extension-second-countable» (X := (sp13)))
private theorem fact1475 : BaireSpace (sp2) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp13)))
private theorem fact1476 : T0Space (sp2) :=
  propLogic33 _ _ fact554 («conditional_rule.closed-extension-t0» (X := (sp13)))
private theorem fact1477 : TopologyByExample.TDSpace (sp17) :=
  propLogic33 _ _ fact555 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1478 : Nonempty (sp41) := by
  have h3225 : Nonempty TopologyByExample.KhalimskyLine := condition385
  let : Nonempty TopologyByExample.KhalimskyLine := h3225
  have h3224 : Nonempty (sp41) := inferInstance
  exact h3224
private theorem fact1479 : ¬(T1Space (sp17)) :=
  have _h3226 : Nonempty (sp41) := condition1478
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1480 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h3229 : Nonempty (sp41) := condition1478
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1481 : ¬(T2Space (sp17)) :=
  have _h3232 : Nonempty (sp41) := condition1478
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1482 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic31 _ _ fact518 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1483 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic31 _ _ fact520 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1484 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic31 _ _ fact522 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1485 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic28 _ _ fact559 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1486 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic36 _ _ _ fact525 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1487 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic31 _ _ fact527 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1488 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic31 _ _ fact529 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1489 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic33 _ _ fact531 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1490 : ¬(CompactSpace (sp17)) :=
  propLogic31 _ _ fact533 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1491 : LocallyCompactSpace (sp17) :=
  propLogic33 _ _ fact535 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1492 : PrespectralSpace (sp17) :=
  propLogic33 _ _ fact537 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1493 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic33 _ _ fact539 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1494 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic31 _ _ fact541 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1495 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h3261 : Nonempty (sp41) := condition1478
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1496 : ¬(Finite (sp17)) :=
  propLogic31 _ _ fact561 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1497 : Countable (sp17) :=
  propLogic33 _ _ fact545 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1498 : FirstCountableTopology (sp17) :=
  propLogic33 _ _ fact547 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1499 : SecondCountableTopology (sp17) :=
  propLogic33 _ _ fact549 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1500 : BaireSpace (sp17) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1501 : T0Space (sp17) :=
  propLogic33 _ _ fact553 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1502 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic31 _ _ fact562 («conditional_rule.closed-extension-t-d» (X := (sp39)))
private theorem fact1503 : ¬(T1Space (sp14)) :=
  have _h3278 : Nonempty (sp39) := condition641
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1504 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h3281 : Nonempty (sp39) := condition641
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1505 : ¬(T2Space (sp14)) :=
  have _h3284 : Nonempty (sp39) := condition641
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1506 : TopologyByExample.DSpace (sp14) :=
  propLogic33 _ _ fact566 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1507 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic31 _ _ fact567 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1508 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic31 _ _ fact568 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1509 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic28 _ _ fact569 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1510 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic36 _ _ _ fact570 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1511 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic31 _ _ fact571 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1512 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic31 _ _ fact572 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1513 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic33 _ _ fact573 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1514 : ¬(CompactSpace (sp14)) :=
  propLogic31 _ _ fact574 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1515 : LocallyCompactSpace (sp14) :=
  propLogic33 _ _ fact575 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1516 : PrespectralSpace (sp14) :=
  propLogic33 _ _ fact576 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1517 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic33 _ _ fact577 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1518 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic31 _ _ fact578 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1519 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h3313 : Nonempty (sp39) := condition641
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1520 : ¬(Finite (sp14)) :=
  propLogic31 _ _ fact580 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1521 : Countable (sp14) :=
  propLogic33 _ _ fact581 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1522 : FirstCountableTopology (sp14) :=
  propLogic33 _ _ fact582 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1523 : SecondCountableTopology (sp14) :=
  propLogic33 _ _ fact583 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1524 : BaireSpace (sp14) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1525 : T0Space (sp14) :=
  propLogic33 _ _ fact585 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1526 : TopologyByExample.TDSpace (sp43) :=
  propLogic33 _ _ fact586 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1527 : ¬(T1Space (sp43)) :=
  have _h3330 : Nonempty (sp68) := condition666
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1528 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h3333 : Nonempty (sp68) := condition666
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1529 : ¬(T2Space (sp43)) :=
  have _h3336 : Nonempty (sp68) := condition666
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1530 : TopologyByExample.DSpace (sp43) :=
  propLogic33 _ _ fact590 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1531 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic31 _ _ fact591 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1532 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic31 _ _ fact592 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1533 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic28 _ _ fact593 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1534 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic36 _ _ _ fact594 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1535 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic31 _ _ fact595 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1536 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic31 _ _ fact596 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1537 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic33 _ _ fact597 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1538 : ¬(CompactSpace (sp43)) :=
  propLogic31 _ _ fact598 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1539 : LocallyCompactSpace (sp43) :=
  propLogic33 _ _ fact599 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1540 : PrespectralSpace (sp43) :=
  propLogic33 _ _ fact600 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1541 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic33 _ _ fact601 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1542 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic31 _ _ fact602 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1543 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h3365 : Nonempty (sp68) := condition666
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1544 : ¬(Finite (sp43)) :=
  propLogic31 _ _ fact604 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1545 : Countable (sp43) :=
  propLogic33 _ _ fact605 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1546 : FirstCountableTopology (sp43) :=
  propLogic33 _ _ fact606 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1547 : SecondCountableTopology (sp43) :=
  propLogic33 _ _ fact607 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1548 : BaireSpace (sp43) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1549 : T0Space (sp43) :=
  propLogic33 _ _ fact609 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1550 : TopologyByExample.DSpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact400 Shared02.fact1026 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1551 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact402 Shared01.fact347 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1552 : TopologyByExample.SoberSpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact401 Shared01.fact341 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1553 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact410 Shared02.fact1027 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1554 : BaireSpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact403 Shared02.fact994 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1555 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic15 _ _ fact640 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1556 : ¬(T1Space (sp3)) :=
  propLogic18 _ _ fact1555 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1557 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic15 _ _ fact646 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1558 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic2 _ _ fact1557 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1559 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp16)))
private theorem fact1560 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp16)) :=
  have _h3402 : Nonempty (sp39) := condition641
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp39)))
private theorem fact1561 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic16 _ _ fact1560 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp16)))
private theorem fact1562 : ¬(T2Space (sp3)) :=
  propLogic23 _ _ _ fact1559 fact1561 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1563 : TopologyByExample.DSpace (sp3) :=
  propLogic20 _ _ fact645 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1564 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic15 _ _ fact647 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1565 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic16 _ _ fact648 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1566 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic104 _ _ _ fact649 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1567 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic15 _ _ fact650 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1568 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic15 _ _ fact651 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1569 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic20 _ _ fact652 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1570 : CompactSpace (sp3) :=
  propLogic20 _ _ fact653 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1571 : LocallyCompactSpace (sp3) :=
  propLogic20 _ _ fact654 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1572 : PrespectralSpace (sp3) :=
  propLogic20 _ _ fact655 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1573 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic20 _ _ fact656 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1574 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic15 _ _ fact657 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1575 : PreconnectedSpace (sp3) :=
  propLogic1 _ _ fact1559 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact1576 : ¬(IndiscreteTopology (sp3)) :=
  propLogic2 _ _ fact1574 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact1577 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic25 _ _ _ fact1575 fact1576 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact1578 : ¬(Finite (sp3)) :=
  propLogic15 _ _ fact659 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1579 : Countable (sp3) :=
  propLogic20 _ _ fact660 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1580 : FirstCountableTopology (sp3) :=
  propLogic20 _ _ fact661 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1581 : SecondCountableTopology (sp3) :=
  propLogic20 _ _ fact662 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1582 : BaireSpace (sp3) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1583 : T0Space (sp3) :=
  propLogic20 _ _ fact664 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1584 : TopologyByExample.TDSpace (sp22) :=
  propLogic20 _ _ fact665 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1585 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp46)))
private theorem fact1586 : PreconnectedSpace (sp22) :=
  propLogic1 _ _ fact1585 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1587 : TopologyByExample.HasIsolatedPoint (sp22) :=
  propLogic12 _ («conditional_rule.closed-extension-isolated-point» (X := (sp46)))
private theorem fact1588 : PreconnectedSpace (sp46) :=
  propLogic12 _ («conditional_rule.open-extension-connected» (X := (sp68)))
private theorem fact1589 : ¬(TotallyDisconnectedSpace (sp68)) :=
  propLogic37 _ _ _ Shared02.fact275 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1590 : ¬(TopologyByExample.HasDispersionPoint (sp46)) :=
  propLogic120 _ _ fact1589 («conditional_rule.open-extension-dispersion-point» (X := (sp68)))
private theorem fact1591 : ¬(CompletelyNormalSpace (sp68)) :=
  propLogic37 _ _ _ Shared02.fact260 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1592 : ¬(CompletelyNormalSpace (sp46)) :=
  propLogic31 _ _ fact1591 («conditional_rule.open-extension-completely-normal» (X := (sp68)))
private theorem fact1593 : ¬(TopologyByExample.BiconnectedSpace (sp46)) :=
  propLogic122 _ _ _ _ fact667 fact1590 fact1592 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp46)) (h1 := h1) (h3 := h3))
private theorem fact1594 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic123 _ _ _ fact1588 fact1593 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp46)))
private theorem fact1595 : ¬(Subsingleton (sp22)) :=
  propLogic18 _ _ fact1594 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp22)))
private theorem fact1596 : ¬(T1Space (sp22)) :=
  propLogic58 _ _ _ _ fact1586 fact1587 fact1595 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp22)))
private theorem fact1597 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic15 _ _ fact671 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1598 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic2 _ _ fact1597 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1599 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp46)) :=
  have _h3481 : Nonempty (sp68) := condition666
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1600 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic16 _ _ fact1599 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp46)))
private theorem fact1601 : ¬(T2Space (sp22)) :=
  propLogic23 _ _ _ fact1585 fact1600 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1602 : TopologyByExample.DSpace (sp22) :=
  propLogic20 _ _ fact670 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1603 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic15 _ _ fact672 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1604 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic16 _ _ fact673 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1605 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic104 _ _ _ fact674 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1606 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic15 _ _ fact675 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1607 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic15 _ _ fact676 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1608 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic20 _ _ fact677 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1609 : CompactSpace (sp22) :=
  propLogic20 _ _ fact678 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1610 : LocallyCompactSpace (sp22) :=
  propLogic20 _ _ fact679 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1611 : PrespectralSpace (sp22) :=
  propLogic20 _ _ fact680 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1612 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic20 _ _ fact681 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1613 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic15 _ _ fact682 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1614 : ¬(IndiscreteTopology (sp22)) :=
  propLogic2 _ _ fact1613 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1615 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic25 _ _ _ fact1586 fact1614 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1616 : ¬(Finite (sp22)) :=
  propLogic15 _ _ fact684 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1617 : Countable (sp22) :=
  propLogic20 _ _ fact685 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1618 : FirstCountableTopology (sp22) :=
  propLogic20 _ _ fact686 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1619 : SecondCountableTopology (sp22) :=
  propLogic20 _ _ fact687 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1620 : BaireSpace (sp22) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1621 : T0Space (sp22) :=
  propLogic20 _ _ fact689 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1622 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic31 _ _ Shared00.fact1318 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1623 : Nonempty (sp57) := by
  have h3529 : Nonempty TopologyByExample.NatTopScottSpace := condition488
  let : Nonempty TopologyByExample.NatTopScottSpace := h3529
  have h3528 : Nonempty (sp57) := inferInstance
  exact h3528
private theorem fact1624 : ¬(T1Space (sp29)) :=
  have _h3530 : Nonempty (sp57) := condition1623
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1625 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3533 : Nonempty (sp57) := condition1623
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1626 : ¬(T2Space (sp29)) :=
  have _h3536 : Nonempty (sp57) := condition1623
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1627 : TopologyByExample.DSpace (sp29) :=
  propLogic33 _ _ fact1550 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1628 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic33 _ _ fact1551 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1629 : TopologyByExample.SoberSpace (sp29) :=
  propLogic33 _ _ fact1552 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1630 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic31 _ _ Shared00.fact1301 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1631 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic33 _ _ fact1553 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1632 : TopologyByExample.BSpace (sp29) :=
  propLogic33 _ _ Shared00.fact1302 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1633 : TopologyByExample.CSpace (sp29) :=
  propLogic33 _ _ Shared00.fact1303 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1634 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic33 _ _ Shared00.fact1308 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1635 : CompactSpace (sp29) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1636 : LocallyCompactSpace (sp29) :=
  propLogic33 _ _ Shared00.fact1315 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1637 : PrespectralSpace (sp29) :=
  propLogic33 _ _ Shared00.fact1307 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1638 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic33 _ _ Shared00.fact1304 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1639 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic31 _ _ Shared00.fact1316 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1640 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h3565 : Nonempty (sp57) := condition1623
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1641 : ¬(Finite (sp29)) :=
  propLogic31 _ _ Shared00.fact1310 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1642 : Countable (sp29) :=
  propLogic33 _ _ Shared00.fact1309 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1643 : FirstCountableTopology (sp29) :=
  propLogic33 _ _ Shared00.fact1313 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1644 : SecondCountableTopology (sp29) :=
  propLogic33 _ _ Shared00.fact1317 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1645 : BaireSpace (sp29) :=
  propLogic33 _ _ fact1554 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1646 : T0Space (sp29) :=
  propLogic33 _ _ Shared00.fact1319 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1647 : TopologyByExample.TDSpace (sp64) :=
  propLogic33 _ _ Shared01.fact343 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1648 : ¬(T1Space (sp64)) :=
  have _h3582 : Nonempty TopologyByExample.KhalimskyLine := condition385
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1649 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3585 : Nonempty TopologyByExample.KhalimskyLine := condition385
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1650 : ¬(T2Space (sp64)) :=
  have _h3588 : Nonempty TopologyByExample.KhalimskyLine := condition385
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1651 : TopologyByExample.DSpace (sp64) :=
  propLogic33 _ _ Shared02.fact1026 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1652 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic33 _ _ Shared01.fact347 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1653 : TopologyByExample.SoberSpace (sp64) :=
  propLogic33 _ _ Shared01.fact341 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1654 : AlexandrovDiscrete (sp64) :=
  propLogic33 _ _ Shared03.fact1080 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1655 : TopologyByExample.ScottTopologySpace (sp64) :=
  propLogic33 _ _ Shared02.fact1027 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1656 : TopologyByExample.BSpace (sp64) :=
  propLogic33 _ _ Shared02.fact1003 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1657 : TopologyByExample.CSpace (sp64) :=
  propLogic33 _ _ Shared02.fact1025 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1658 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic33 _ _ Shared03.fact1082 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1659 : CompactSpace (sp64) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1660 : LocallyCompactSpace (sp64) :=
  propLogic33 _ _ Shared03.fact1081 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1661 : PrespectralSpace (sp64) :=
  propLogic33 _ _ Shared02.fact1004 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1662 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic33 _ _ Shared03.fact1072 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1663 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic31 _ _ Shared03.fact1089 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1664 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3617 : Nonempty TopologyByExample.KhalimskyLine := condition385
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1665 : ¬(Finite (sp64)) :=
  propLogic31 _ _ Shared02.fact1012 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1666 : Countable (sp64) :=
  propLogic33 _ _ Shared03.fact1084 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1667 : FirstCountableTopology (sp64) :=
  propLogic33 _ _ Shared02.fact1014 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1668 : SecondCountableTopology (sp64) :=
  propLogic33 _ _ Shared02.fact1030 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1669 : BaireSpace (sp64) :=
  propLogic33 _ _ Shared02.fact994 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1670 : T0Space (sp64) :=
  propLogic33 _ _ Shared03.fact1095 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1671 : TopologyByExample.TDSpace (sp0) :=
  propLogic72 _ _ _ fact740 Shared00.fact420 («conditional_rule.sum-t-d» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1672 : ¬(T1Space (sp0)) :=
  propLogic39 _ _ _ fact743 («conditional_rule.sum-t1» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1673 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic39 _ _ _ fact744 («conditional_rule.sum-kc-space» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1674 : ¬(T2Space (sp0)) :=
  propLogic39 _ _ _ fact745 («conditional_rule.sum-t2» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1675 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic39 _ _ _ fact746 («conditional_rule.sum-d-space» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1676 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic39 _ _ _ fact747 («conditional_rule.sum-well-filtered» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1677 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic39 _ _ _ fact748 («conditional_rule.sum-sober» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1678 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic39 _ _ _ fact749 («conditional_rule.sum-alexandrov» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1679 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic39 _ _ _ fact750 («conditional_rule.sum-scott» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1680 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic39 _ _ _ fact751 («conditional_rule.sum-b-space» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1681 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic39 _ _ _ fact752 («conditional_rule.sum-c-space» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1682 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic72 _ _ _ fact753 Shared00.fact408 («conditional_rule.sum-core-compact» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1683 : ¬(CompactSpace (sp0)) :=
  propLogic39 _ _ _ fact754 («conditional_rule.sum-compact» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1684 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic37 _ _ _ Shared00.fact401 («conditional_rule.sum-locally-compact» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1685 : ¬(PrespectralSpace (sp0)) :=
  propLogic39 _ _ _ fact756 («conditional_rule.sum-compact-open-basis» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1686 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic39 _ _ _ fact757 («conditional_rule.sum-coherent» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1687 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic39 _ _ _ fact758 («conditional_rule.sum-noetherian» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1688 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic39 _ _ _ fact759 («conditional_rule.sum-zero-dimensional» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1689 : ¬(Finite (sp0)) :=
  propLogic39 _ _ _ fact760 («conditional_rule.sum-finite» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1690 : ¬(Countable (sp0)) :=
  propLogic39 _ _ _ fact761 («conditional_rule.sum-countable» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1691 : ¬(FirstCountableTopology (sp0)) :=
  propLogic39 _ _ _ fact762 («conditional_rule.sum-first-countable» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1692 : ¬(SecondCountableTopology (sp0)) :=
  propLogic39 _ _ _ fact763 («conditional_rule.sum-second-countable» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1693 : BaireSpace (sp0) :=
  propLogic72 _ _ _ fact764 Shared00.fact400 («conditional_rule.sum-baire» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1694 : T0Space (sp0) :=
  propLogic72 _ _ _ fact765 Shared00.fact422 («conditional_rule.sum-t0» (X := (sp4)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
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
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared02.fact1067, Shared02.fact1074, fact27, fact29, Shared02.fact1060, fact31, fact33, fact36, fact38, fact49, fact51, Shared02.fact1057, fact53, fact57, fact58, fact60, fact65, fact66, fact69, fact74, fact79, fact82, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true Shared02.fact1067) (dec_false Shared02.fact1074) (dec_false fact27) (dec_false fact29) (dec_false Shared02.fact1060) (dec_false fact31) (dec_false fact33) (dec_false fact36) (dec_false fact38) (dec_false fact49) (dec_false fact51) (dec_true Shared02.fact1057) (dec_false fact53) (dec_true fact57) (dec_false fact58) (dec_false fact60) (dec_false fact65) (dec_false fact66) (dec_false fact69) (dec_false fact74) (dec_false fact79) (dec_false fact82) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared02.fact1072, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared03.fact1334, Shared03.fact1336, fact87, fact89, Shared03.fact1327, Shared03.fact1337, Shared03.fact1333, Shared03.fact1319, Shared03.fact1331, Shared03.fact1320, Shared03.fact1321, Shared03.fact1325, Shared03.fact1323, fact91, Shared03.fact1324, Shared03.fact1322, Shared03.fact1330, fact93, Shared03.fact1328, Shared03.fact1326, Shared03.fact1329, Shared03.fact1332, fact95⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false Shared03.fact1334) (dec_false Shared03.fact1336) (dec_false fact87) (dec_false fact89) (dec_true Shared03.fact1327) (dec_false Shared03.fact1337) (dec_false Shared03.fact1333) (dec_false Shared03.fact1319) (dec_false Shared03.fact1331) (dec_false Shared03.fact1320) (dec_false Shared03.fact1321) (dec_true Shared03.fact1325) (dec_false Shared03.fact1323) (dec_true fact91) (dec_false Shared03.fact1324) (dec_false Shared03.fact1322) (dec_false Shared03.fact1330) (dec_false fact93) (dec_false Shared03.fact1328) (dec_false Shared03.fact1326) (dec_false Shared03.fact1329) (dec_false Shared03.fact1332) (dec_false fact95)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared03.fact1335, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact96, fact97, fact86, fact88, Shared03.fact900, Shared03.fact908, Shared03.fact906, Shared03.fact892, Shared03.fact904, Shared03.fact893, Shared03.fact894, Shared03.fact898, Shared03.fact896, fact90, Shared03.fact897, Shared03.fact895, Shared03.fact903, fact92, Shared03.fact901, Shared03.fact899, Shared03.fact902, Shared03.fact905, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact96) (dec_true fact97) (dec_false fact86) (dec_false fact88) (dec_true Shared03.fact900) (dec_false Shared03.fact908) (dec_false Shared03.fact906) (dec_false Shared03.fact892) (dec_false Shared03.fact904) (dec_false Shared03.fact893) (dec_false Shared03.fact894) (dec_true Shared03.fact898) (dec_false Shared03.fact896) (dec_true fact90) (dec_false Shared03.fact897) (dec_false Shared03.fact895) (dec_false Shared03.fact903) (dec_false fact92) (dec_false Shared03.fact901) (dec_false Shared03.fact899) (dec_false Shared03.fact902) (dec_false Shared03.fact905) (dec_false fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact907, realises31⟩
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
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact260, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact260) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_true fact273) (dec_true fact274) (dec_true fact275) (dec_false fact276) (dec_true fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact285, realises290⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact1066, Shared02.fact1073, fact26, fact28, Shared02.fact1059, fact30, fact32, fact286, fact287, fact288, fact289, Shared02.fact1056, fact52, fact56, fact290, fact59, fact291, fact292, fact293, fact294, fact296, fact298, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true Shared02.fact1066) (dec_false Shared02.fact1073) (dec_false fact26) (dec_false fact28) (dec_false Shared02.fact1059) (dec_false fact30) (dec_false fact32) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_true Shared02.fact1056) (dec_false fact52) (dec_true fact56) (dec_false fact290) (dec_false fact59) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact296) (dec_true fact298) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact1071, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_true fact319) (dec_true fact320) (dec_false fact321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact322, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact323, fact324, fact325, fact326, fact328, fact330, fact332, fact333, fact335, fact337, fact339, fact341, fact343, fact345, fact347, fact349, fact351, fact352, fact353, fact355, fact357, fact359, fact361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact328) (dec_false fact330) (dec_false fact332) (dec_false fact333) (dec_false fact335) (dec_false fact337) (dec_false fact339) (dec_true fact341) (dec_false fact343) (dec_true fact345) (dec_true fact347) (dec_false fact349) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact355) (dec_true fact357) (dec_true fact359) (dec_false fact361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact363, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact364, fact365, fact366, fact367, fact327, fact329, fact331, fact368, fact334, fact336, fact338, fact340, fact342, fact344, fact346, fact348, fact350, fact369, fact370, fact354, fact356, fact358, fact360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact327) (dec_false fact329) (dec_false fact331) (dec_false fact368) (dec_false fact334) (dec_false fact336) (dec_false fact338) (dec_true fact340) (dec_false fact342) (dec_true fact344) (dec_true fact346) (dec_false fact348) (dec_false fact350) (dec_false fact369) (dec_false fact370) (dec_false fact354) (dec_true fact356) (dec_true fact358) (dec_false fact360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact362, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact371, fact372, fact373, fact374, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact384, fact388, fact390, fact392, fact394, fact396, fact397, fact398, fact400, fact402, fact404, fact405⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact384) (dec_false fact388) (dec_true fact390) (dec_true fact392) (dec_false fact394) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact400) (dec_true fact402) (dec_true fact404) (dec_false fact405)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact407, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_true fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_true fact419) (dec_false fact420) (dec_true fact421) (dec_true fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_true fact429) (dec_false fact430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact431, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_true fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_true fact452) (dec_true fact453) (dec_false fact454)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact455, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared03.fact636, fact456, fact457, fact458, Shared03.fact611, Shared03.fact643, Shared03.fact633, Shared03.fact590, Shared03.fact624, Shared03.fact592, Shared03.fact594, Shared03.fact604, fact459, Shared03.fact620, Shared03.fact602, Shared03.fact599, Shared03.fact622, fact460, Shared03.fact613, Shared03.fact606, Shared03.fact618, Shared03.fact627, fact461⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false Shared03.fact636) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_true Shared03.fact611) (dec_false Shared03.fact643) (dec_false Shared03.fact633) (dec_false Shared03.fact590) (dec_false Shared03.fact624) (dec_false Shared03.fact592) (dec_false Shared03.fact594) (dec_false Shared03.fact604) (dec_false fact459) (dec_false Shared03.fact620) (dec_false Shared03.fact602) (dec_true Shared03.fact599) (dec_false Shared03.fact622) (dec_false fact460) (dec_false Shared03.fact613) (dec_false Shared03.fact606) (dec_true Shared03.fact618) (dec_true Shared03.fact627) (dec_false fact461)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared03.fact640, realises373⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact462, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact462) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_true fact475) (dec_false fact476) (dec_false fact477) (dec_true fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_true fact483) (dec_true fact484) (dec_false fact485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact486, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨Shared03.fact637, fact491, fact492, fact493, Shared03.fact612, Shared03.fact644, Shared03.fact634, Shared03.fact591, Shared03.fact625, Shared03.fact593, Shared03.fact595, Shared03.fact605, Shared03.fact601, Shared03.fact621, Shared03.fact603, Shared03.fact600, Shared03.fact623, fact494, Shared03.fact614, Shared03.fact607, Shared03.fact619, Shared03.fact628, fact495⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false Shared03.fact637) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_true Shared03.fact612) (dec_false Shared03.fact644) (dec_false Shared03.fact634) (dec_false Shared03.fact591) (dec_false Shared03.fact625) (dec_false Shared03.fact593) (dec_false Shared03.fact595) (dec_false Shared03.fact605) (dec_true Shared03.fact601) (dec_false Shared03.fact621) (dec_false Shared03.fact603) (dec_true Shared03.fact600) (dec_false Shared03.fact623) (dec_false fact494) (dec_false Shared03.fact614) (dec_false Shared03.fact607) (dec_true Shared03.fact619) (dec_true Shared03.fact628) (dec_false fact495)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, Shared03.fact641, realises382⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact100, fact99, fact103, fact98, fact106, fact108, fact110, fact499, fact500, fact504, fact503, fact505, fact508, fact502, fact509, fact120, fact510, fact126, fact512, fact129, fact506, fact513, fact136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact100) (dec_true fact99) (dec_true fact103) (dec_true fact98) (dec_true fact106) (dec_true fact108) (dec_true fact110) (dec_false fact499) (dec_false fact500) (dec_false fact504) (dec_false fact503) (dec_false fact505) (dec_false fact508) (dec_false fact502) (dec_false fact509) (dec_true fact120) (dec_false fact510) (dec_false fact126) (dec_false fact512) (dec_true fact129) (dec_true fact506) (dec_true fact513) (dec_false fact136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact138, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact514, fact515, fact516, fact517, fact519, fact521, fact523, fact524, fact526, fact528, fact530, fact532, fact534, fact536, fact538, fact540, fact542, fact543, fact544, fact546, fact548, fact550, fact552⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact519) (dec_false fact521) (dec_false fact523) (dec_false fact524) (dec_false fact526) (dec_false fact528) (dec_false fact530) (dec_true fact532) (dec_false fact534) (dec_true fact536) (dec_true fact538) (dec_true fact540) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_true fact546) (dec_true fact548) (dec_true fact550) (dec_false fact552)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact554, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact555, fact556, fact557, fact558, fact518, fact520, fact522, fact559, fact525, fact527, fact529, fact531, fact533, fact535, fact537, fact539, fact541, fact560, fact561, fact545, fact547, fact549, fact551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact518) (dec_false fact520) (dec_false fact522) (dec_false fact559) (dec_false fact525) (dec_false fact527) (dec_false fact529) (dec_true fact531) (dec_false fact533) (dec_true fact535) (dec_true fact537) (dec_true fact539) (dec_false fact541) (dec_false fact560) (dec_false fact561) (dec_true fact545) (dec_true fact547) (dec_true fact549) (dec_false fact551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact553, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_true fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_true fact573) (dec_false fact574) (dec_true fact575) (dec_true fact576) (dec_true fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_true fact581) (dec_true fact582) (dec_true fact583) (dec_false fact584)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact585, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_true fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_true fact597) (dec_false fact598) (dec_true fact599) (dec_true fact600) (dec_true fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_true fact605) (dec_true fact606) (dec_true fact607) (dec_false fact608)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact609, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact620, fact622, fact623, fact624, fact625, fact626, fact628, fact629, fact630, fact631, fact633, fact634, fact635, fact636⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_true fact618) (dec_true fact620) (dec_true fact622) (dec_true fact623) (dec_false fact624) (dec_true fact625) (dec_true fact626) (dec_true fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_true fact633) (dec_true fact634) (dec_true fact635) (dec_false fact636)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact637, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact638, Shared00.fact1297, Shared00.fact1288, Shared00.fact1298, Shared00.fact1285, Shared00.fact1299, Shared00.fact1295, fact639, Shared00.fact1293, fact619, fact621, Shared00.fact1284, Shared00.fact1282, Shared00.fact1289, Shared00.fact1283, fact627, Shared00.fact1290, Shared00.fact1300, Shared00.fact1286, fact632, Shared00.fact1287, Shared00.fact1294, Shared00.fact1281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact638) (dec_false Shared00.fact1297) (dec_false Shared00.fact1288) (dec_false Shared00.fact1298) (dec_false Shared00.fact1285) (dec_false Shared00.fact1299) (dec_false Shared00.fact1295) (dec_true fact639) (dec_true Shared00.fact1293) (dec_true fact619) (dec_true fact621) (dec_true Shared00.fact1284) (dec_false Shared00.fact1282) (dec_true Shared00.fact1289) (dec_true Shared00.fact1283) (dec_true fact627) (dec_false Shared00.fact1290) (dec_false Shared00.fact1300) (dec_false Shared00.fact1286) (dec_true fact632) (dec_true Shared00.fact1287) (dec_true Shared00.fact1294) (dec_false Shared00.fact1281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared00.fact1296, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact640, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact640) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_true fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_true fact652) (dec_true fact653) (dec_true fact654) (dec_true fact655) (dec_true fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_true fact660) (dec_true fact661) (dec_true fact662) (dec_false fact663)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact664, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact665, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact665) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_true fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_true fact677) (dec_true fact678) (dec_true fact679) (dec_true fact680) (dec_true fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_true fact685) (dec_true fact686) (dec_true fact687) (dec_false fact688)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact689, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact690, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact690) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_true fact700) (dec_true fact701) (dec_true fact702) (dec_true fact703) (dec_true fact704) (dec_true fact705) (dec_true fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_true fact710) (dec_true fact711) (dec_true fact712) (dec_false fact713)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact714, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact715, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact715) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_true fact723) (dec_true fact724) (dec_true fact725) (dec_true fact726) (dec_true fact727) (dec_true fact728) (dec_true fact729) (dec_true fact730) (dec_true fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_true fact735) (dec_true fact736) (dec_true fact737) (dec_false fact738)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact739, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact740, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact740) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_false fact754) (dec_true fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_true fact764)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact765, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared00.fact323, Shared00.fact328, Shared00.fact307, Shared00.fact329, Shared00.fact297, Shared00.fact332, Shared00.fact320, Shared00.fact250, Shared00.fact314, Shared00.fact253, Shared00.fact257, Shared00.fact280, Shared00.fact267, fact766, Shared00.fact271, Shared00.fact261, Shared00.fact311, Shared00.fact333, Shared00.fact301, Shared00.fact287, Shared00.fact304, Shared00.fact317, Shared00.fact254⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false Shared00.fact323) (dec_false Shared00.fact328) (dec_false Shared00.fact307) (dec_false Shared00.fact329) (dec_true Shared00.fact297) (dec_false Shared00.fact332) (dec_false Shared00.fact320) (dec_false Shared00.fact250) (dec_false Shared00.fact314) (dec_false Shared00.fact253) (dec_false Shared00.fact257) (dec_true Shared00.fact280) (dec_false Shared00.fact267) (dec_true fact766) (dec_false Shared00.fact271) (dec_false Shared00.fact261) (dec_false Shared00.fact311) (dec_false Shared00.fact333) (dec_false Shared00.fact301) (dec_false Shared00.fact287) (dec_false Shared00.fact304) (dec_false Shared00.fact317) (dec_true Shared00.fact254)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, Shared00.fact327, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772) (dec_true fact773) (dec_true fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_true fact779) (dec_false fact780) (dec_true fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact791, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact792, fact794, fact795, fact796, fact798, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact820⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact792) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_true fact798) (dec_true fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_true fact806) (dec_true fact808) (dec_true fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_true fact820)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact821, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_true fact826) (dec_true fact827) (dec_true fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_true fact833) (dec_true fact834) (dec_true fact835) (dec_false fact836) (dec_true fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_true fact845)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact846, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨Shared02.fact1063, Shared02.fact1062, fact40, fact847, fact797, fact799, fact54, fact35, fact37, fact48, fact50, Shared02.fact1053, fact807, fact55, fact47, fact837, fact64, fact46, fact68, fact73, fact78, fact81, fact819⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true Shared02.fact1063) (dec_true Shared02.fact1062) (dec_true fact40) (dec_true fact847) (dec_true fact797) (dec_true fact799) (dec_true fact54) (dec_false fact35) (dec_false fact37) (dec_false fact48) (dec_false fact50) (dec_true Shared02.fact1053) (dec_true fact807) (dec_true fact55) (dec_false fact47) (dec_true fact837) (dec_false fact64) (dec_false fact46) (dec_false fact68) (dec_false fact73) (dec_false fact78) (dec_false fact81) (dec_true fact819)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, Shared02.fact1069, realises629⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact848, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact848) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_true fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_true fact860) (dec_false fact861) (dec_true fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_true fact869) (dec_false fact870) (dec_true fact871)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact872, realises759⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877) (dec_true fact878) (dec_true fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_true fact884) (dec_false fact885) (dec_true fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_true fact893) (dec_false fact894) (dec_true fact895)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact896, realises761⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact897, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact897) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_true fact909) (dec_false fact910) (dec_true fact911) (dec_false fact912) (dec_true fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_true fact918) (dec_false fact919) (dec_true fact920)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact921, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact922, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact922) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_true fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_true fact934) (dec_false fact935) (dec_true fact936) (dec_false fact937) (dec_true fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_true fact943) (dec_false fact944) (dec_true fact945)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact946, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_true fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_true fact958) (dec_false fact959) (dec_true fact960) (dec_false fact961) (dec_true fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_false fact968) (dec_true fact969)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact970, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_true fact975) (dec_true fact976) (dec_true fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_true fact982) (dec_false fact983) (dec_true fact984) (dec_false fact985) (dec_true fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_true fact991) (dec_false fact992) (dec_true fact993)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact994, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_true fact999) (dec_true fact1000) (dec_true fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_true fact1006) (dec_false fact1007) (dec_true fact1008) (dec_false fact1009) (dec_true fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_true fact1015) (dec_false fact1016) (dec_true fact1017)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1018, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared03.fact343, Shared03.fact326, Shared03.fact331, Shared03.fact325, Shared03.fact352, Shared03.fact360, Shared03.fact358, Shared03.fact330, Shared03.fact356, Shared03.fact337, Shared03.fact344, Shared03.fact348, Shared03.fact346, Shared03.fact347, Shared03.fact336, Shared03.fact345, Shared03.fact355, Shared03.fact335, Shared03.fact353, Shared03.fact351, Shared03.fact354, Shared03.fact357, Shared03.fact342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared03.fact343) (dec_true Shared03.fact326) (dec_true Shared03.fact331) (dec_true Shared03.fact325) (dec_true Shared03.fact352) (dec_true Shared03.fact360) (dec_true Shared03.fact358) (dec_false Shared03.fact330) (dec_false Shared03.fact356) (dec_false Shared03.fact337) (dec_false Shared03.fact344) (dec_true Shared03.fact348) (dec_false Shared03.fact346) (dec_true Shared03.fact347) (dec_false Shared03.fact336) (dec_true Shared03.fact345) (dec_false Shared03.fact355) (dec_false Shared03.fact335) (dec_false Shared03.fact353) (dec_false Shared03.fact351) (dec_true Shared03.fact354) (dec_false Shared03.fact357) (dec_true Shared03.fact342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared03.fact359, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_true fact1023) (dec_true fact1024) (dec_true fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_true fact1030) (dec_true fact1031) (dec_true fact1032) (dec_false fact1033) (dec_true fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039) (dec_false fact1040) (dec_true fact1041)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1042, realises842⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063) (dec_true fact1064) (dec_true fact1065)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1066, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_true fact1071) (dec_true fact1072) (dec_true fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_true fact1088) (dec_true fact1089)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1090, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1091, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1091) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_true fact1114) (dec_true fact1115) (dec_true fact1116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1117, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1118, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1118) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_true fact1126) (dec_true fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_true fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_true fact1141) (dec_true fact1142) (dec_true fact1143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1144, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1145, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1145) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_false fact1158) (dec_true fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_true fact1167) (dec_true fact1168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1169, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1170, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1170) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_true fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_true fact1182) (dec_false fact1183) (dec_true fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1191) (dec_true fact1192) (dec_true fact1193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1194, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199) (dec_true fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_true fact1206) (dec_false fact1207) (dec_true fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_true fact1215) (dec_true fact1216) (dec_true fact1217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1218, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_true fact1223) (dec_true fact1224) (dec_true fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1230) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_true fact1239) (dec_true fact1240) (dec_true fact1241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1242, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared03.fact302, Shared03.fact301, Shared03.fact317, Shared03.fact321, Shared03.fact314, Shared03.fact322, Shared03.fact319, Shared03.fact298, Shared03.fact318, Shared03.fact297, Shared03.fact303, Shared03.fact311, Shared03.fact307, Shared03.fact310, Shared03.fact296, Shared03.fact304, Shared03.fact315, Shared03.fact323, Shared03.fact316, Shared03.fact313, fact295, fact297, Shared03.fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared03.fact302) (dec_true Shared03.fact301) (dec_false Shared03.fact317) (dec_false Shared03.fact321) (dec_true Shared03.fact314) (dec_true Shared03.fact322) (dec_true Shared03.fact319) (dec_false Shared03.fact298) (dec_false Shared03.fact318) (dec_false Shared03.fact297) (dec_false Shared03.fact303) (dec_true Shared03.fact311) (dec_false Shared03.fact307) (dec_true Shared03.fact310) (dec_false Shared03.fact296) (dec_false Shared03.fact304) (dec_false Shared03.fact315) (dec_false Shared03.fact323) (dec_false Shared03.fact316) (dec_false Shared03.fact313) (dec_true fact295) (dec_true fact297) (dec_true Shared03.fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared03.fact320, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1243, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1243) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_true fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255) (dec_false fact1256) (dec_true fact1257) (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_true fact1264) (dec_true fact1265) (dec_true fact1266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1267, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1268, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1268) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1281) (dec_true fact1282) (dec_true fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_true fact1289) (dec_true fact1290) (dec_true fact1291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1292, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1293, fact1294, fact1295, fact1296, fact1297, fact1299, fact1301, fact1302, fact1304, fact1306, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_true fact1299) (dec_true fact1301) (dec_false fact1302) (dec_false fact1304) (dec_false fact1306) (dec_false fact1308) (dec_true fact1309) (dec_false fact1310) (dec_true fact1311) (dec_true fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_true fact1318) (dec_true fact1319) (dec_true fact1321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1322, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1323, fact1324, fact1325, fact1326, fact375, fact1298, fact1300, fact1327, fact1303, fact1305, fact1307, fact383, fact387, fact389, fact391, fact393, fact395, fact1328, fact1329, fact399, fact401, fact403, fact1320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_true fact375) (dec_true fact1298) (dec_true fact1300) (dec_false fact1327) (dec_false fact1303) (dec_false fact1305) (dec_false fact1307) (dec_true fact383) (dec_false fact387) (dec_true fact389) (dec_true fact391) (dec_false fact393) (dec_false fact395) (dec_false fact1328) (dec_false fact1329) (dec_false fact399) (dec_true fact401) (dec_true fact403) (dec_true fact1320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact406, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_true fact1350) (dec_true fact1351) (dec_true fact1352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1353, realises952⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_true fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_true fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_true fact1374) (dec_true fact1375) (dec_true fact1376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1377, realises953⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_true fact1382) (dec_true fact1383) (dec_true fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_true fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_true fact1398) (dec_true fact1399) (dec_true fact1400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1401, realises955⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1402, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1402) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_true fact1415) (dec_false fact1416) (dec_false fact1417) (dec_true fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_true fact1424) (dec_true fact1425)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1426, realises960⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1427, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1427) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_true fact1433) (dec_true fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_false fact1441) (dec_false fact1442) (dec_true fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_true fact1449) (dec_true fact1450)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1451, realises963⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1452, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1452) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_false fact1465) (dec_true fact1466) (dec_true fact1467) (dec_true fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_true fact1473) (dec_true fact1474) (dec_true fact1475)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1476, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1477, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1477) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_true fact1489) (dec_false fact1490) (dec_true fact1491) (dec_true fact1492) (dec_true fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_true fact1497) (dec_true fact1498) (dec_true fact1499) (dec_true fact1500)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1501, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_true fact1513) (dec_false fact1514) (dec_true fact1515) (dec_true fact1516) (dec_true fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_true fact1521) (dec_true fact1522) (dec_true fact1523) (dec_true fact1524)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1525, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_true fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_true fact1537) (dec_false fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547) (dec_true fact1548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1549, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared00.fact1318, Shared00.fact1320, Shared00.fact1314, Shared00.fact1321, fact1550, fact1551, fact1552, Shared00.fact1301, fact1553, Shared00.fact1302, Shared00.fact1303, Shared00.fact1308, Shared00.fact1305, Shared00.fact1315, Shared00.fact1307, Shared00.fact1304, Shared00.fact1316, Shared00.fact1322, Shared00.fact1310, Shared00.fact1309, Shared00.fact1313, Shared00.fact1317, fact1554⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared00.fact1318) (dec_false Shared00.fact1320) (dec_false Shared00.fact1314) (dec_false Shared00.fact1321) (dec_true fact1550) (dec_true fact1551) (dec_true fact1552) (dec_false Shared00.fact1301) (dec_true fact1553) (dec_true Shared00.fact1302) (dec_true Shared00.fact1303) (dec_true Shared00.fact1308) (dec_false Shared00.fact1305) (dec_true Shared00.fact1315) (dec_true Shared00.fact1307) (dec_true Shared00.fact1304) (dec_false Shared00.fact1316) (dec_false Shared00.fact1322) (dec_false Shared00.fact1310) (dec_true Shared00.fact1309) (dec_true Shared00.fact1313) (dec_true Shared00.fact1317) (dec_true fact1554)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared00.fact1319, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared01.fact343, Shared02.fact1038, Shared02.fact1020, Shared02.fact1043, Shared02.fact1026, Shared01.fact347, Shared01.fact341, Shared03.fact1080, Shared02.fact1027, Shared02.fact1003, Shared02.fact1025, Shared03.fact1082, Shared03.fact1078, Shared03.fact1081, Shared02.fact1004, Shared03.fact1072, Shared03.fact1089, Shared02.fact1019, Shared02.fact1012, Shared03.fact1084, Shared02.fact1014, Shared02.fact1030, Shared02.fact994⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared01.fact343) (dec_false Shared02.fact1038) (dec_false Shared02.fact1020) (dec_false Shared02.fact1043) (dec_true Shared02.fact1026) (dec_true Shared01.fact347) (dec_true Shared01.fact341) (dec_true Shared03.fact1080) (dec_true Shared02.fact1027) (dec_true Shared02.fact1003) (dec_true Shared02.fact1025) (dec_true Shared03.fact1082) (dec_false Shared03.fact1078) (dec_true Shared03.fact1081) (dec_true Shared02.fact1004) (dec_true Shared03.fact1072) (dec_false Shared03.fact1089) (dec_false Shared02.fact1019) (dec_false Shared02.fact1012) (dec_true Shared03.fact1084) (dec_true Shared02.fact1014) (dec_true Shared02.fact1030) (dec_true Shared02.fact994)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact1095, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1555, fact1556, fact1558, fact1562, fact1563, fact1557, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1555) (dec_false fact1556) (dec_false fact1558) (dec_false fact1562) (dec_true fact1563) (dec_false fact1557) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_true fact1569) (dec_true fact1570) (dec_true fact1571) (dec_true fact1572) (dec_true fact1573) (dec_false fact1574) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_true fact1580) (dec_true fact1581) (dec_true fact1582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1583, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1584, fact1596, fact1598, fact1601, fact1602, fact1597, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1584) (dec_false fact1596) (dec_false fact1598) (dec_false fact1601) (dec_true fact1602) (dec_false fact1597) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_true fact1608) (dec_true fact1609) (dec_true fact1610) (dec_true fact1611) (dec_true fact1612) (dec_false fact1613) (dec_false fact1615) (dec_false fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619) (dec_true fact1620)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1621, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1622, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1622) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_true fact1627) (dec_true fact1628) (dec_true fact1629) (dec_false fact1630) (dec_true fact1631) (dec_true fact1632) (dec_true fact1633) (dec_true fact1634) (dec_true fact1635) (dec_true fact1636) (dec_true fact1637) (dec_true fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_true fact1642) (dec_true fact1643) (dec_true fact1644) (dec_true fact1645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1646, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_true fact1651) (dec_true fact1652) (dec_true fact1653) (dec_true fact1654) (dec_true fact1655) (dec_true fact1656) (dec_true fact1657) (dec_true fact1658) (dec_true fact1659) (dec_true fact1660) (dec_true fact1661) (dec_true fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_true fact1666) (dec_true fact1667) (dec_true fact1668) (dec_true fact1669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1670, realises1098⟩
-- 10000000000100000000001: sum(closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov))), duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1197 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1197 : Core.studyRow ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4196353 : Nat).testBit i.val) :=
  Core.mk_realises 4196353 (dec_true fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_true fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_true fact1693)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1694, realises1197⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
