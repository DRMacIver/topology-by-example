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
private noncomputable abbrev sp29 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp30 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))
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
  propLogic47 _ _ _ Shared02.fact423 Shared00.fact426 («conditional_rule.sum-t-d» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp13)) :=
  propLogic40 _ _ _ Shared00.fact415 («conditional_rule.sum-t1» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic45 _ _ _ Shared02.fact438 («conditional_rule.sum-kc-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp13)) :=
  propLogic45 _ _ _ Shared02.fact442 («conditional_rule.sum-t2» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp13) :=
  propLogic47 _ _ _ Shared03.fact1219 Shared00.fact410 («conditional_rule.sum-d-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic2 _ _ Shared02.fact440 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp71)))
private theorem fact6 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic47 _ _ _ fact5 Shared00.fact429 («conditional_rule.sum-well-filtered» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic40 _ _ _ Shared00.fact425 («conditional_rule.sum-sober» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic45 _ _ _ Shared02.fact419 («conditional_rule.sum-alexandrov» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic45 _ _ _ Shared02.fact439 («conditional_rule.sum-scott» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic45 _ _ _ Shared02.fact418 («conditional_rule.sum-b-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic45 _ _ _ Shared02.fact424 («conditional_rule.sum-c-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic40 _ _ _ Shared00.fact408 («conditional_rule.sum-core-compact» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(CompactSpace (sp13)) :=
  propLogic45 _ _ _ Shared02.fact428 («conditional_rule.sum-compact» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic40 _ _ _ Shared00.fact418 («conditional_rule.sum-locally-compact» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(PrespectralSpace (sp13)) :=
  propLogic45 _ _ _ Shared02.fact417 («conditional_rule.sum-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic45 _ _ _ Shared02.fact425 («conditional_rule.sum-coherent» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic45 _ _ _ Shared02.fact436 («conditional_rule.sum-noetherian» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic45 _ _ _ Shared02.fact443 («conditional_rule.sum-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Finite (sp13)) :=
  propLogic45 _ _ _ Shared02.fact437 («conditional_rule.sum-finite» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(Countable (sp13)) :=
  propLogic45 _ _ _ Shared02.fact434 («conditional_rule.sum-countable» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(FirstCountableTopology (sp13)) :=
  propLogic40 _ _ _ Shared00.fact412 («conditional_rule.sum-first-countable» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(SecondCountableTopology (sp13)) :=
  propLogic40 _ _ _ Shared00.fact424 («conditional_rule.sum-second-countable» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : ¬(BaireSpace (sp13)) :=
  propLogic40 _ _ _ Shared00.fact402 («conditional_rule.sum-baire» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact24 : T0Space (sp13) :=
  propLogic47 _ _ _ Shared03.fact1224 Shared00.fact427 («conditional_rule.sum-t0» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition25 : Nonempty (sp71) := by
  have h54 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h54
  have h55 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h54
    exact (inferInstance))
  let : Nonempty Bool := h55
  have h53 : Nonempty (sp71) := (by
    let I := Bool
    let h_nontrivial := h54
    let h_nonempty := h55
    exact (inferInstance))
  exact h53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition26 : Nonempty TopologyByExample.NatUpperSpace := by
  have h57 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h57
private theorem fact27 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h56 : Nonempty (sp71) := condition25
  have _h58 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic54 _ _ _ Shared02.fact438 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic49 _ _ _ fact27 («conditional_rule.sum-kc-space» (X := (sp70)) (Y := (sp53)))
private theorem fact29 : ¬(T2Space (sp53)) :=
  have _h63 : Nonempty (sp71) := condition25
  have _h64 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic45 _ _ _ Shared02.fact442 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact30 : ¬(T2Space (sp24)) :=
  propLogic49 _ _ _ fact29 («conditional_rule.sum-t2» (X := (sp70)) (Y := (sp53)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  have _h69 : Nonempty (sp71) := condition25
  have _h70 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic44 _ _ _ _ _ Shared03.fact1177 («conditional_rule.product-well-filtered-transfers» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact32 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic49 _ _ _ fact31 («conditional_rule.sum-well-filtered» (X := (sp70)) (Y := (sp53)))
private theorem fact33 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  have _h75 : Nonempty (sp71) := condition25
  have _h76 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic40 _ _ _ Shared03.fact1178 («conditional_rule.product-sober» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact34 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic49 _ _ _ fact33 («conditional_rule.sum-sober» (X := (sp70)) (Y := (sp53)))
private theorem fact35 : ¬(LocallyPathConnectedSpace (sp70)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact36 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp70)))
private theorem fact37 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic50 _ _ _ fact36 («conditional_rule.sum-alexandrov» (X := (sp70)) (Y := (sp53)))
private theorem fact38 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic30 _ _ _ Shared03.fact327 fact36 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp70)))
private theorem fact39 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic50 _ _ _ fact38 («conditional_rule.sum-scott» (X := (sp70)) (Y := (sp53)))
private theorem fact40 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact41 : TopologyByExample.KCSpace (sp70) :=
  propLogic107 _ _ _ _ _ _ _ _ _ _ Shared03.fact319 fact40 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact42 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact43 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact44 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact45 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact46 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic34 _ _ _ fact43 fact45 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic18 _ _ fact46 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact48 : ¬(PrespectralSpace (sp70)) :=
  propLogic60 _ _ _ fact41 fact47 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp70)))
private theorem fact49 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp70)))
private theorem fact50 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic50 _ _ _ fact49 («conditional_rule.sum-b-space» (X := (sp70)) (Y := (sp53)))
private theorem fact51 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic30 _ _ _ Shared03.fact327 fact36 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp70)))
private theorem fact52 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic50 _ _ _ fact51 («conditional_rule.sum-c-space» (X := (sp70)) (Y := (sp53)))
private theorem fact53 : ¬(CompactSpace (sp53)) :=
  have _h109 : Nonempty (sp71) := condition25
  have _h110 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic45 _ _ _ Shared02.fact428 («conditional_rule.product-compact» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact54 : ¬(CompactSpace (sp24)) :=
  propLogic49 _ _ _ fact53 («conditional_rule.sum-compact» (X := (sp70)) (Y := (sp53)))
private theorem fact55 : LocallyCompactSpace (sp53) :=
  propLogic7 _ _ _ Shared03.fact1214 Shared03.fact117 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact56 : LocallyCompactSpace (sp24) :=
  propLogic48 _ _ _ Shared03.fact323 fact55 («conditional_rule.sum-locally-compact» (X := (sp70)) (Y := (sp53)))
private theorem fact57 : ¬(PrespectralSpace (sp24)) :=
  propLogic50 _ _ _ fact48 («conditional_rule.sum-compact-open-basis» (X := (sp70)) (Y := (sp53)))
private theorem fact58 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h121 : Nonempty (sp71) := condition25
  have _h122 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic56 _ _ _ _ _ Shared02.fact425 («conditional_rule.product-coherent-transfers» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact59 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic49 _ _ _ fact58 («conditional_rule.sum-coherent» (X := (sp70)) (Y := (sp53)))
private theorem fact60 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact61 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact62 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact63 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic18 _ _ fact62 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic50 _ _ _ fact63 («conditional_rule.sum-noetherian» (X := (sp70)) (Y := (sp53)))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic50 _ _ _ fact47 («conditional_rule.sum-zero-dimensional» (X := (sp70)) (Y := (sp53)))
private theorem fact66 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact67 : ¬(Finite (sp70)) :=
  propLogic19 _ _ fact66 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact68 : ¬(Finite (sp24)) :=
  propLogic50 _ _ _ fact67 («conditional_rule.sum-finite» (X := (sp70)) (Y := (sp53)))
private theorem fact69 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact70 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact71 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact72 : ¬(Countable (sp70)) :=
  propLogic19 _ _ fact71 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact73 : ¬(Countable (sp24)) :=
  propLogic50 _ _ _ fact72 («conditional_rule.sum-countable» (X := (sp70)) (Y := (sp53)))
private theorem fact74 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact75 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact76 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic39 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact77 : ¬(FirstCountableTopology (sp70)) :=
  propLogic117 _ _ _ Shared03.fact325 fact76 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact78 : ¬(FirstCountableTopology (sp24)) :=
  propLogic50 _ _ _ fact77 («conditional_rule.sum-first-countable» (X := (sp70)) (Y := (sp53)))
private theorem fact79 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact80 : ¬(SecondCountableTopology (sp70)) :=
  propLogic18 _ _ fact79 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact81 : ¬(SecondCountableTopology (sp24)) :=
  propLogic50 _ _ _ fact80 («conditional_rule.sum-second-countable» (X := (sp70)) (Y := (sp53)))
private theorem fact82 : ¬(BaireSpace (sp53)) :=
  have _h163 : Nonempty (sp71) := condition25
  have _h164 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic55 _ _ _ _ _ _ _ Shared03.fact530 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact83 : ¬(BaireSpace (sp24)) :=
  propLogic49 _ _ _ fact82 («conditional_rule.sum-baire» (X := (sp70)) (Y := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition84 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h170 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h170
private theorem fact85 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h169 : Nonempty (sp71) := condition25
  have _h171 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic64 _ _ _ Shared02.fact919 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic51 _ _ _ fact85 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact87 : ¬(T2Space (sp45)) :=
  have _h176 : Nonempty (sp71) := condition25
  have _h177 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic49 _ _ _ Shared02.fact939 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact88 : ¬(T2Space (sp21)) :=
  propLogic51 _ _ _ fact87 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact89 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  have _h182 : Nonempty (sp71) := condition25
  have _h183 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic66 _ _ _ _ _ Shared03.fact165 («conditional_rule.product-well-filtered-transfers» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact90 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic51 _ _ _ fact89 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact91 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  have _h188 : Nonempty (sp71) := condition25
  have _h189 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic49 _ _ _ Shared03.fact166 («conditional_rule.product-sober» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact92 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic51 _ _ _ fact91 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact93 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h194 : Nonempty (sp71) := condition25
  have _h195 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic49 _ _ _ Shared03.fact189 («conditional_rule.product-alexandrov» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact94 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic51 _ _ _ fact93 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact95 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h200 : Nonempty (sp71) := condition25
  have _h201 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic66 _ _ _ _ _ Shared03.fact155 («conditional_rule.product-scott-transfers» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact96 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic51 _ _ _ fact95 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact97 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h206 : Nonempty (sp71) := condition25
  have _h207 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic49 _ _ _ Shared03.fact78 («conditional_rule.product-b-space» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact98 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic51 _ _ _ fact97 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact99 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h212 : Nonempty (sp71) := condition25
  have _h213 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic49 _ _ _ Shared03.fact77 («conditional_rule.product-c-space» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact100 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic51 _ _ _ fact99 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact101 : ¬(CompactSpace (sp45)) :=
  have _h218 : Nonempty (sp71) := condition25
  have _h219 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic50 _ _ _ Shared02.fact428 («conditional_rule.product-compact» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact102 : ¬(CompactSpace (sp21)) :=
  propLogic51 _ _ _ fact101 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact103 : LocallyCompactSpace (sp45) :=
  propLogic63 _ _ _ Shared03.fact1214 Shared03.fact114 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact104 : LocallyCompactSpace (sp21) :=
  propLogic53 _ _ _ Shared03.fact628 fact103 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact105 : ¬(PrespectralSpace (sp45)) :=
  have _h228 : Nonempty (sp71) := condition25
  have _h229 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic50 _ _ _ Shared02.fact417 («conditional_rule.product-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact106 : ¬(PrespectralSpace (sp21)) :=
  propLogic51 _ _ _ fact105 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact107 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  have _h234 : Nonempty (sp71) := condition25
  have _h235 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic62 _ _ _ _ _ Shared02.fact425 («conditional_rule.product-coherent-transfers» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact108 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic51 _ _ _ fact107 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact109 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h240 : Nonempty (sp71) := condition25
  have _h241 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic50 _ _ _ Shared02.fact436 («conditional_rule.product-noetherian» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact110 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic51 _ _ _ fact109 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact111 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h246 : Nonempty (sp71) := condition25
  have _h247 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic49 _ _ _ Shared02.fact943 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact112 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic51 _ _ _ fact111 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact113 : ¬(Finite (sp45)) :=
  have _h252 : Nonempty (sp71) := condition25
  have _h253 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic49 _ _ _ Shared03.fact223 («conditional_rule.product-finite» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact114 : ¬(Finite (sp21)) :=
  propLogic51 _ _ _ fact113 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact115 : ¬(Countable (sp45)) :=
  have _h258 : Nonempty (sp71) := condition25
  have _h259 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic50 _ _ _ Shared02.fact434 («conditional_rule.product-countable» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact116 : ¬(Countable (sp21)) :=
  propLogic51 _ _ _ fact115 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact117 : ¬(FirstCountableTopology (sp45)) :=
  have _h264 : Nonempty (sp71) := condition25
  propLogic18 _ _ Shared03.fact139 («conditional_rule.product-first-countable-second-factor» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact118 : ¬(FirstCountableTopology (sp21)) :=
  propLogic51 _ _ _ fact117 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact119 : ¬(SecondCountableTopology (sp45)) :=
  have _h269 : Nonempty (sp71) := condition25
  propLogic18 _ _ Shared03.fact160 («conditional_rule.product-second-countable-second-factor» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact120 : ¬(SecondCountableTopology (sp21)) :=
  propLogic51 _ _ _ fact119 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact121 : ¬(BaireSpace (sp45)) :=
  have _h274 : Nonempty (sp71) := condition25
  have _h275 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic61 _ _ _ _ _ _ _ Shared02.fact899 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact122 : ¬(BaireSpace (sp21)) :=
  propLogic51 _ _ _ fact121 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact123 : TopologyByExample.TDSpace (sp45) :=
  propLogic63 _ _ _ Shared02.fact423 Shared02.fact930 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact124 : T1Space (sp45) :=
  propLogic63 _ _ _ Shared03.fact1218 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact126 : T1Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact127 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact128 : TopologyByExample.TDSpace (sp65) :=
  propLogic47 _ _ _ Shared02.fact41 fact127 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact129 : T1Space (sp65) :=
  propLogic47 _ _ _ Shared02.fact37 fact126 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact130 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact131 : TopologyByExample.KCSpace (sp65) :=
  propLogic47 _ _ _ Shared02.fact27 fact130 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact132 : T2Space (sp65) :=
  propLogic47 _ _ _ Shared02.fact26 fact125 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact133 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact134 : TopologyByExample.DSpace (sp65) :=
  propLogic47 _ _ _ Shared02.fact38 fact133 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact135 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic2 _ _ fact130 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact136 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic47 _ _ _ Shared02.fact43 fact135 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact137 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact138 : TopologyByExample.SoberSpace (sp65) :=
  propLogic47 _ _ _ Shared02.fact35 fact137 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact139 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic45 _ _ _ Shared02.fact16 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact140 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic45 _ _ _ Shared02.fact42 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact141 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic45 _ _ _ Shared02.fact20 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact142 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic45 _ _ _ Shared02.fact19 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact143 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic45 _ _ _ Shared02.fact36 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact144 : ¬(CompactSpace (sp65)) :=
  propLogic45 _ _ _ Shared02.fact32 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact145 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic45 _ _ _ Shared02.fact33 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact146 : ¬(PrespectralSpace (sp65)) :=
  propLogic45 _ _ _ Shared02.fact34 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact147 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact130 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact148 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic47 _ _ _ Shared02.fact28 fact147 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact149 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic45 _ _ _ Shared02.fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact150 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact151 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact152 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact153 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact152 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact154 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic40 _ _ _ fact153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact155 : ¬(Finite (sp65)) :=
  propLogic45 _ _ _ Shared02.fact39 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact156 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact157 : Countable (sp65) :=
  propLogic47 _ _ _ Shared02.fact17 fact156 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact158 : ¬(FirstCountableTopology (sp65)) :=
  propLogic45 _ _ _ Shared02.fact15 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact159 : ¬(SecondCountableTopology (sp65)) :=
  propLogic45 _ _ _ Shared02.fact18 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact160 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact161 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic41 _ _ _ _ fact156 fact126 fact160 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition162 : Nonempty TopologyByExample.KirchSpace := by
  have h350 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h350
private theorem fact163 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h351 : Nonempty TopologyByExample.KirchSpace := condition162
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact164 : ¬(BaireSpace (sp65)) :=
  propLogic40 _ _ _ fact163 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact165 : T0Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact166 : T0Space (sp65) :=
  propLogic47 _ _ _ Shared02.fact24 fact165 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact167 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic49 _ _ _ Shared03.fact782 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact168 : ¬(T1Space (sp29)) :=
  propLogic49 _ _ _ Shared03.fact785 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact169 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic49 _ _ _ Shared03.fact775 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact170 : ¬(T2Space (sp29)) :=
  propLogic49 _ _ _ Shared03.fact786 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact171 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic49 _ _ _ Shared03.fact771 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact172 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic49 _ _ _ Shared03.fact787 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact173 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic49 _ _ _ Shared03.fact780 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact174 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic50 _ _ _ Shared03.fact336 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact175 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic50 _ _ _ Shared03.fact362 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact176 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic50 _ _ _ Shared03.fact343 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact177 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic50 _ _ _ Shared03.fact350 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact178 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic48 _ _ _ Shared03.fact354 Shared03.fact769 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact179 : ¬(CompactSpace (sp29)) :=
  propLogic50 _ _ _ Shared03.fact352 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact180 : LocallyCompactSpace (sp29) :=
  propLogic48 _ _ _ Shared03.fact353 Shared03.fact776 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact181 : ¬(PrespectralSpace (sp29)) :=
  propLogic50 _ _ _ Shared03.fact342 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact182 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic49 _ _ _ Shared03.fact765 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact183 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic50 _ _ _ Shared03.fact361 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact184 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic50 _ _ _ Shared03.fact341 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact185 : ¬(Finite (sp29)) :=
  propLogic50 _ _ _ Shared03.fact359 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact186 : ¬(Countable (sp29)) :=
  propLogic50 _ _ _ Shared03.fact357 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact187 : FirstCountableTopology (sp29) :=
  propLogic48 _ _ _ Shared03.fact360 Shared03.fact774 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact188 : ¬(SecondCountableTopology (sp29)) :=
  propLogic50 _ _ _ Shared03.fact363 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact189 : ¬(BaireSpace (sp29)) :=
  propLogic49 _ _ _ Shared03.fact764 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact190 : T0Space (sp29) :=
  propLogic48 _ _ _ Shared03.fact365 Shared03.fact783 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact191 : TopologyByExample.TDSpace (sp36) :=
  propLogic53 _ _ _ Shared03.fact349 Shared01.fact630 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact192 : ¬(T1Space (sp36)) :=
  propLogic51 _ _ _ Shared01.fact632 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact193 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic51 _ _ _ Shared01.fact624 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact194 : ¬(T2Space (sp36)) :=
  propLogic51 _ _ _ Shared01.fact634 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact195 : TopologyByExample.DSpace (sp36) :=
  propLogic53 _ _ _ Shared03.fact358 Shared01.fact620 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact196 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic51 _ _ _ Shared01.fact635 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact197 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic51 _ _ _ Shared01.fact629 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact198 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic52 _ _ _ Shared03.fact336 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact199 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic52 _ _ _ Shared03.fact362 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact200 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic52 _ _ _ Shared03.fact343 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact201 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic52 _ _ _ Shared03.fact350 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact202 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic53 _ _ _ Shared03.fact354 Shared01.fact618 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact203 : ¬(CompactSpace (sp36)) :=
  propLogic52 _ _ _ Shared03.fact352 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact204 : LocallyCompactSpace (sp36) :=
  propLogic53 _ _ _ Shared03.fact353 Shared01.fact625 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact205 : ¬(PrespectralSpace (sp36)) :=
  propLogic52 _ _ _ Shared03.fact342 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact206 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic51 _ _ _ Shared01.fact616 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact207 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic52 _ _ _ Shared03.fact361 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact208 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic52 _ _ _ Shared03.fact341 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact209 : ¬(Finite (sp36)) :=
  propLogic52 _ _ _ Shared03.fact359 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact210 : ¬(Countable (sp36)) :=
  propLogic52 _ _ _ Shared03.fact357 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact211 : FirstCountableTopology (sp36) :=
  propLogic53 _ _ _ Shared03.fact360 Shared01.fact622 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact212 : ¬(SecondCountableTopology (sp36)) :=
  propLogic52 _ _ _ Shared03.fact363 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact213 : ¬(BaireSpace (sp36)) :=
  propLogic51 _ _ _ Shared01.fact614 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact214 : T0Space (sp36) :=
  propLogic53 _ _ _ Shared03.fact365 Shared01.fact631 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact215 : TopologyByExample.TDSpace (sp41) :=
  propLogic53 _ _ _ Shared03.fact349 Shared02.fact757 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact216 : T1Space (sp41) :=
  propLogic53 _ _ _ Shared03.fact332 Shared02.fact759 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact217 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic51 _ _ _ Shared02.fact749 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact218 : ¬(T2Space (sp41)) :=
  propLogic51 _ _ _ Shared02.fact761 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact219 : TopologyByExample.DSpace (sp41) :=
  propLogic53 _ _ _ Shared03.fact358 Shared02.fact744 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact220 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic51 _ _ _ Shared02.fact762 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact221 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic51 _ _ _ Shared02.fact755 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact222 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic52 _ _ _ Shared03.fact336 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact223 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic52 _ _ _ Shared03.fact362 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact224 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic52 _ _ _ Shared03.fact343 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact225 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic52 _ _ _ Shared03.fact350 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact226 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic53 _ _ _ Shared03.fact354 Shared02.fact741 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact227 : ¬(CompactSpace (sp41)) :=
  propLogic52 _ _ _ Shared03.fact352 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact228 : LocallyCompactSpace (sp41) :=
  propLogic53 _ _ _ Shared03.fact353 Shared02.fact750 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact229 : ¬(PrespectralSpace (sp41)) :=
  propLogic52 _ _ _ Shared03.fact342 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact230 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic51 _ _ _ Shared02.fact738 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact231 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic52 _ _ _ Shared03.fact361 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact232 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic52 _ _ _ Shared03.fact341 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact233 : ¬(Finite (sp41)) :=
  propLogic52 _ _ _ Shared03.fact359 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact234 : ¬(Countable (sp41)) :=
  propLogic52 _ _ _ Shared03.fact357 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact235 : FirstCountableTopology (sp41) :=
  propLogic53 _ _ _ Shared03.fact360 Shared02.fact747 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact236 : ¬(SecondCountableTopology (sp41)) :=
  propLogic52 _ _ _ Shared03.fact363 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact237 : ¬(BaireSpace (sp41)) :=
  propLogic51 _ _ _ Shared02.fact736 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact238 : T0Space (sp41) :=
  propLogic53 _ _ _ Shared03.fact365 Shared02.fact758 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact239 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic9 _ _ fact167 («conditional_rule.open-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition240 : Nonempty TopologyByExample.LongRay := by
  have h506 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition241 : Nonempty (sp29) := by
  have h507 : Nonempty TopologyByExample.LongRay := condition240
  let : Nonempty TopologyByExample.LongRay := h507
  have h505 : Nonempty (sp29) := inferInstance
  exact h505
private theorem fact242 : ¬(T1Space (sp9)) :=
  have _h508 : Nonempty (sp29) := condition241
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact243 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h511 : Nonempty (sp29) := condition241
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact244 : ¬(T2Space (sp9)) :=
  have _h514 : Nonempty (sp29) := condition241
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact245 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic9 _ _ fact171 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact246 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic9 _ _ fact172 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact247 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic9 _ _ fact173 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact248 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic9 _ _ fact174 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact249 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic9 _ _ fact175 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact250 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic9 _ _ fact176 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact251 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic9 _ _ fact177 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact252 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic11 _ _ fact178 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact253 : CompactSpace (sp9) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact254 : LocallyCompactSpace (sp9) :=
  propLogic11 _ _ fact180 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact255 : ¬(PrespectralSpace (sp9)) :=
  propLogic9 _ _ fact181 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact256 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic9 _ _ fact182 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact257 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic9 _ _ fact183 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact258 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h543 : Nonempty (sp29) := condition241
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact259 : ¬(Finite (sp9)) :=
  propLogic9 _ _ fact185 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact260 : ¬(Countable (sp9)) :=
  propLogic9 _ _ fact186 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact261 : FirstCountableTopology (sp9) :=
  propLogic11 _ _ fact187 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact262 : ¬(SecondCountableTopology (sp9)) :=
  propLogic9 _ _ fact188 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact263 : ¬(BaireSpace (sp9)) :=
  propLogic9 _ _ fact189 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact264 : T0Space (sp9) :=
  propLogic11 _ _ fact190 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact265 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic40 _ _ _ Shared03.fact781 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact266 : ¬(T1Space (sp64)) :=
  propLogic40 _ _ _ Shared03.fact784 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact267 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic40 _ _ _ Shared02.fact1122 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact268 : ¬(T2Space (sp64)) :=
  propLogic40 _ _ _ Shared02.fact1126 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact269 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic40 _ _ _ Shared03.fact770 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact270 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic40 _ _ _ Shared03.fact778 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact271 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic40 _ _ _ Shared03.fact779 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact272 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic45 _ _ _ Shared03.fact336 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact273 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic45 _ _ _ Shared03.fact362 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact274 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic45 _ _ _ Shared03.fact343 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact275 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic45 _ _ _ Shared03.fact350 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact276 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic47 _ _ _ Shared03.fact354 Shared03.fact768 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact277 : ¬(CompactSpace (sp64)) :=
  propLogic45 _ _ _ Shared03.fact352 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact278 : LocallyCompactSpace (sp64) :=
  propLogic47 _ _ _ Shared03.fact353 Shared03.fact767 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact279 : ¬(PrespectralSpace (sp64)) :=
  propLogic45 _ _ _ Shared03.fact342 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact280 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic47 _ _ _ Shared03.fact351 Shared02.fact536 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact281 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic45 _ _ _ Shared03.fact361 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact282 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic45 _ _ _ Shared03.fact341 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact283 : ¬(Finite (sp64)) :=
  propLogic45 _ _ _ Shared03.fact359 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact284 : ¬(Countable (sp64)) :=
  propLogic45 _ _ _ Shared03.fact357 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact285 : FirstCountableTopology (sp64) :=
  propLogic47 _ _ _ Shared03.fact360 Shared03.fact773 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact286 : ¬(SecondCountableTopology (sp64)) :=
  propLogic45 _ _ _ Shared03.fact363 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact287 : ¬(BaireSpace (sp64)) :=
  propLogic40 _ _ _ Shared03.fact762 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact288 : T0Space (sp64) :=
  propLogic47 _ _ _ Shared03.fact365 Shared03.fact777 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact289 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic51 _ _ _ Shared03.fact604 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact290 : ¬(T1Space (sp44)) :=
  propLogic51 _ _ _ Shared03.fact606 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact291 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic51 _ _ _ Shared03.fact599 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact292 : ¬(T2Space (sp44)) :=
  propLogic51 _ _ _ Shared03.fact608 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact293 : TopologyByExample.DSpace (sp44) :=
  propLogic53 _ _ _ Shared03.fact358 Shared03.fact595 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact294 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic51 _ _ _ Shared03.fact609 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact295 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic51 _ _ _ Shared03.fact603 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact296 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic52 _ _ _ Shared03.fact336 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact297 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic52 _ _ _ Shared03.fact362 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact298 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic52 _ _ _ Shared03.fact343 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact299 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic52 _ _ _ Shared03.fact350 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact300 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic53 _ _ _ Shared03.fact354 Shared03.fact593 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact301 : ¬(CompactSpace (sp44)) :=
  propLogic52 _ _ _ Shared03.fact352 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact302 : LocallyCompactSpace (sp44) :=
  propLogic53 _ _ _ Shared03.fact353 Shared03.fact600 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact303 : ¬(PrespectralSpace (sp44)) :=
  propLogic52 _ _ _ Shared03.fact342 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact304 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic53 _ _ _ Shared03.fact351 Shared03.fact589 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact305 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic52 _ _ _ Shared03.fact361 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact306 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic52 _ _ _ Shared03.fact341 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact307 : ¬(Finite (sp44)) :=
  propLogic52 _ _ _ Shared03.fact359 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact308 : ¬(Countable (sp44)) :=
  propLogic52 _ _ _ Shared03.fact357 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact309 : FirstCountableTopology (sp44) :=
  propLogic53 _ _ _ Shared03.fact360 Shared03.fact597 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact310 : ¬(SecondCountableTopology (sp44)) :=
  propLogic52 _ _ _ Shared03.fact363 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact311 : ¬(BaireSpace (sp44)) :=
  propLogic51 _ _ _ Shared03.fact586 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact312 : T0Space (sp44) :=
  propLogic53 _ _ _ Shared03.fact365 Shared03.fact605 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact313 : TopologyByExample.TDSpace (sp49) :=
  propLogic47 _ _ _ Shared03.fact349 Shared03.fact518 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact314 : ¬(T1Space (sp49)) :=
  propLogic40 _ _ _ Shared03.fact521 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact315 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic40 _ _ _ Shared03.fact511 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact316 : ¬(T2Space (sp49)) :=
  propLogic40 _ _ _ Shared03.fact522 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact317 : TopologyByExample.DSpace (sp49) :=
  propLogic47 _ _ _ Shared03.fact358 Shared03.fact503 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact318 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic40 _ _ _ Shared03.fact523 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact319 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic40 _ _ _ Shared03.fact517 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact320 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic45 _ _ _ Shared03.fact336 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact321 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic45 _ _ _ Shared03.fact362 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact322 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic45 _ _ _ Shared03.fact343 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact323 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic45 _ _ _ Shared03.fact350 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact324 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic47 _ _ _ Shared03.fact354 Shared03.fact501 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact325 : ¬(CompactSpace (sp49)) :=
  propLogic45 _ _ _ Shared03.fact352 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact326 : LocallyCompactSpace (sp49) :=
  propLogic47 _ _ _ Shared03.fact353 Shared03.fact512 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact327 : ¬(PrespectralSpace (sp49)) :=
  propLogic45 _ _ _ Shared03.fact342 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact328 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic47 _ _ _ Shared03.fact351 Shared03.fact496 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact329 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic45 _ _ _ Shared03.fact361 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact330 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic45 _ _ _ Shared03.fact341 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact331 : ¬(Finite (sp49)) :=
  propLogic45 _ _ _ Shared03.fact359 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact332 : ¬(Countable (sp49)) :=
  propLogic45 _ _ _ Shared03.fact357 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact333 : FirstCountableTopology (sp49) :=
  propLogic47 _ _ _ Shared03.fact360 Shared03.fact510 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact334 : ¬(SecondCountableTopology (sp49)) :=
  propLogic45 _ _ _ Shared03.fact363 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact335 : ¬(BaireSpace (sp49)) :=
  propLogic40 _ _ _ Shared03.fact492 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact336 : T0Space (sp49) :=
  propLogic47 _ _ _ Shared03.fact365 Shared03.fact520 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact337 : TopologyByExample.TDSpace (sp69) :=
  propLogic48 _ _ _ Shared03.fact349 Shared03.fact513 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact338 : T1Space (sp69) :=
  propLogic48 _ _ _ Shared03.fact332 Shared03.fact480 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact339 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic49 _ _ _ Shared03.fact598 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact340 : ¬(T2Space (sp69)) :=
  propLogic49 _ _ _ Shared03.fact607 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact341 : TopologyByExample.DSpace (sp69) :=
  propLogic48 _ _ _ Shared03.fact358 Shared03.fact481 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact342 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic49 _ _ _ Shared03.fact482 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact343 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic49 _ _ _ Shared03.fact483 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact344 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic49 _ _ _ Shared03.fact478 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact345 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic49 _ _ _ Shared03.fact514 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact346 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic49 _ _ _ Shared03.fact485 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact347 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic49 _ _ _ Shared03.fact484 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact348 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic48 _ _ _ Shared03.fact354 Shared03.fact500 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact349 : ¬(CompactSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact352 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact350 : LocallyCompactSpace (sp69) :=
  propLogic48 _ _ _ Shared03.fact353 Shared03.fact499 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact351 : ¬(PrespectralSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact342 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact352 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic48 _ _ _ Shared03.fact351 Shared03.fact495 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact353 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic50 _ _ _ Shared03.fact361 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact354 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic49 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact355 : ¬(Finite (sp69)) :=
  propLogic49 _ _ _ Shared03.fact506 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact356 : ¬(Countable (sp69)) :=
  propLogic50 _ _ _ Shared03.fact357 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact357 : FirstCountableTopology (sp69) :=
  propLogic48 _ _ _ Shared03.fact360 Shared03.fact509 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact358 : ¬(SecondCountableTopology (sp69)) :=
  propLogic50 _ _ _ Shared03.fact363 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact359 : ¬(BaireSpace (sp69)) :=
  propLogic49 _ _ _ Shared03.fact491 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact360 : T0Space (sp69) :=
  propLogic48 _ _ _ Shared03.fact365 Shared03.fact519 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact361 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic9 _ _ fact265 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition362 : Nonempty (sp64) := by
  have h753 : Nonempty TopologyByExample.LongRay := condition240
  let : Nonempty TopologyByExample.LongRay := h753
  have h752 : Nonempty (sp64) := inferInstance
  exact h752
private theorem fact363 : ¬(T1Space (sp39)) :=
  have _h754 : Nonempty (sp64) := condition362
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact364 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h757 : Nonempty (sp64) := condition362
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact365 : ¬(T2Space (sp39)) :=
  have _h760 : Nonempty (sp64) := condition362
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact366 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic9 _ _ fact269 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact367 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic9 _ _ fact270 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact368 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic9 _ _ fact271 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact369 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic9 _ _ fact272 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact370 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic9 _ _ fact273 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact371 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic9 _ _ fact274 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact372 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic9 _ _ fact275 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact373 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic11 _ _ fact276 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact374 : CompactSpace (sp39) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact375 : LocallyCompactSpace (sp39) :=
  propLogic11 _ _ fact278 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact376 : ¬(PrespectralSpace (sp39)) :=
  propLogic9 _ _ fact279 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact377 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic11 _ _ fact280 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact378 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic9 _ _ fact281 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact379 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h789 : Nonempty (sp64) := condition362
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact380 : ¬(Finite (sp39)) :=
  propLogic9 _ _ fact283 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact381 : ¬(Countable (sp39)) :=
  propLogic9 _ _ fact284 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact382 : FirstCountableTopology (sp39) :=
  propLogic11 _ _ fact285 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact383 : ¬(SecondCountableTopology (sp39)) :=
  propLogic9 _ _ fact286 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact384 : ¬(BaireSpace (sp39)) :=
  propLogic9 _ _ fact287 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact385 : T0Space (sp39) :=
  propLogic11 _ _ fact288 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact386 : TopologyByExample.TDSpace (sp50) :=
  propLogic11 _ _ fact337 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition387 : Nonempty (sp69) := by
  have h807 : Nonempty TopologyByExample.LongRay := condition240
  let : Nonempty TopologyByExample.LongRay := h807
  have h806 : Nonempty (sp69) := inferInstance
  exact h806
private theorem fact388 : ¬(T1Space (sp50)) :=
  have _h808 : Nonempty (sp69) := condition387
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact389 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h811 : Nonempty (sp69) := condition387
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact390 : ¬(T2Space (sp50)) :=
  have _h814 : Nonempty (sp69) := condition387
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact391 : TopologyByExample.DSpace (sp50) :=
  propLogic11 _ _ fact341 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact392 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic9 _ _ fact342 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact393 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic9 _ _ fact343 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact394 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic9 _ _ fact344 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact395 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic9 _ _ fact345 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact396 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic9 _ _ fact346 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact397 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic9 _ _ fact347 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact398 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic11 _ _ fact348 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact399 : CompactSpace (sp50) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact400 : LocallyCompactSpace (sp50) :=
  propLogic11 _ _ fact350 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact401 : ¬(PrespectralSpace (sp50)) :=
  propLogic9 _ _ fact351 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact402 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic11 _ _ fact352 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact403 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic9 _ _ fact353 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact404 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h843 : Nonempty (sp69) := condition387
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact405 : ¬(Finite (sp50)) :=
  propLogic9 _ _ fact355 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact406 : ¬(Countable (sp50)) :=
  propLogic9 _ _ fact356 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact407 : FirstCountableTopology (sp50) :=
  propLogic11 _ _ fact357 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact408 : ¬(SecondCountableTopology (sp50)) :=
  propLogic9 _ _ fact358 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact409 : ¬(BaireSpace (sp50)) :=
  propLogic9 _ _ fact359 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact410 : T0Space (sp50) :=
  propLogic11 _ _ fact360 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact411 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h858 : Nonempty (sp71) := condition25
  have _h859 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic45 _ _ _ Shared02.fact419 («conditional_rule.product-alexandrov» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact412 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h862 : Nonempty (sp71) := condition25
  have _h863 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic46 _ _ _ _ _ Shared02.fact439 («conditional_rule.product-scott-transfers» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact413 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h866 : Nonempty (sp71) := condition25
  have _h867 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic45 _ _ _ Shared02.fact418 («conditional_rule.product-b-space» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact414 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h870 : Nonempty (sp71) := condition25
  have _h871 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic45 _ _ _ Shared02.fact424 («conditional_rule.product-c-space» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact415 : ¬(PrespectralSpace (sp53)) :=
  have _h874 : Nonempty (sp71) := condition25
  have _h875 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic45 _ _ _ Shared02.fact417 («conditional_rule.product-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact416 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h878 : Nonempty (sp71) := condition25
  have _h879 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic45 _ _ _ Shared02.fact436 («conditional_rule.product-noetherian» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact417 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h882 : Nonempty (sp71) := condition25
  have _h883 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic45 _ _ _ Shared02.fact443 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact418 : ¬(Finite (sp53)) :=
  have _h886 : Nonempty (sp71) := condition25
  have _h887 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic45 _ _ _ Shared02.fact437 («conditional_rule.product-finite» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact419 : ¬(Countable (sp53)) :=
  have _h890 : Nonempty (sp71) := condition25
  have _h891 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic45 _ _ _ Shared02.fact434 («conditional_rule.product-countable» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact420 : FirstCountableTopology (sp71) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact421 : FirstCountableTopology (sp53) :=
  propLogic7 _ _ _ fact420 Shared03.fact556 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact422 : SecondCountableTopology (sp71) :=
  have h898 : Finite Bool := inferInstance
  let : Finite Bool := h898
  have h899 : Countable Bool := (by
    let I := Bool
    let h_finite := h898
    exact (inferInstance))
  let : Countable Bool := h899
  (by
    let I := Bool
    let h_finite := h898
    let h_countable := h899
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact423 : SecondCountableTopology (sp53) :=
  propLogic7 _ _ _ fact422 Shared03.fact1174 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact424 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic51 _ _ _ Shared03.fact604 («conditional_rule.sum-t-d» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact425 : ¬(T1Space (sp32)) :=
  propLogic51 _ _ _ Shared03.fact606 («conditional_rule.sum-t1» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact426 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic52 _ _ _ Shared02.fact438 («conditional_rule.sum-kc-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact427 : ¬(T2Space (sp32)) :=
  propLogic52 _ _ _ Shared02.fact442 («conditional_rule.sum-t2» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact428 : TopologyByExample.DSpace (sp32) :=
  propLogic53 _ _ _ Shared03.fact1219 Shared03.fact595 («conditional_rule.sum-d-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact429 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic51 _ _ _ Shared03.fact609 («conditional_rule.sum-well-filtered» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact430 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic51 _ _ _ Shared03.fact603 («conditional_rule.sum-sober» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact431 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic52 _ _ _ Shared02.fact419 («conditional_rule.sum-alexandrov» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact432 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic52 _ _ _ Shared02.fact439 («conditional_rule.sum-scott» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact433 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic52 _ _ _ Shared02.fact418 («conditional_rule.sum-b-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact434 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic52 _ _ _ Shared02.fact424 («conditional_rule.sum-c-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact435 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic53 _ _ _ Shared03.fact1215 Shared03.fact593 («conditional_rule.sum-core-compact» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact436 : ¬(CompactSpace (sp32)) :=
  propLogic52 _ _ _ Shared02.fact428 («conditional_rule.sum-compact» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact437 : LocallyCompactSpace (sp32) :=
  propLogic53 _ _ _ Shared03.fact1214 Shared03.fact600 («conditional_rule.sum-locally-compact» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact438 : ¬(PrespectralSpace (sp32)) :=
  propLogic52 _ _ _ Shared02.fact417 («conditional_rule.sum-compact-open-basis» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact439 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic52 _ _ _ Shared02.fact425 («conditional_rule.sum-coherent» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact440 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic52 _ _ _ Shared02.fact436 («conditional_rule.sum-noetherian» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact441 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic52 _ _ _ Shared02.fact443 («conditional_rule.sum-zero-dimensional» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact442 : ¬(Finite (sp32)) :=
  propLogic52 _ _ _ Shared02.fact437 («conditional_rule.sum-finite» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact443 : ¬(Countable (sp32)) :=
  propLogic52 _ _ _ Shared02.fact434 («conditional_rule.sum-countable» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact444 : FirstCountableTopology (sp32) :=
  propLogic53 _ _ _ fact420 Shared03.fact597 («conditional_rule.sum-first-countable» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact445 : SecondCountableTopology (sp32) :=
  propLogic53 _ _ _ fact422 Shared03.fact602 («conditional_rule.sum-second-countable» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact446 : ¬(BaireSpace (sp32)) :=
  propLogic51 _ _ _ Shared03.fact586 («conditional_rule.sum-baire» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact447 : T0Space (sp32) :=
  propLogic53 _ _ _ Shared03.fact1224 Shared03.fact605 («conditional_rule.sum-t0» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact448 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic52 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact449 : ¬(T1Space (sp6)) :=
  propLogic52 _ _ _ Shared03.fact414 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact450 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic52 _ _ _ Shared03.fact412 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact451 : ¬(T2Space (sp6)) :=
  propLogic52 _ _ _ Shared03.fact415 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact452 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic51 _ _ _ Shared00.fact638 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact453 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic51 _ _ _ fact452 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact454 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic51 _ _ _ Shared00.fact655 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact455 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic51 _ _ _ fact454 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact456 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic51 _ _ _ Shared00.fact650 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact457 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic51 _ _ _ fact456 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact458 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic52 _ _ _ Shared03.fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact459 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic51 _ _ _ Shared00.fact645 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact460 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic51 _ _ _ fact459 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact461 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic51 _ _ _ Shared00.fact628 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact462 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic51 _ _ _ fact461 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact463 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic51 _ _ _ Shared00.fact631 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact464 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic51 _ _ _ fact463 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact465 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic53 _ _ _ Shared03.fact112 Shared00.fact636 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact466 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic53 _ _ _ Shared03.fact109 fact465 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact467 : ¬(CompactSpace (sp27)) :=
  propLogic52 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact468 : ¬(CompactSpace (sp6)) :=
  propLogic51 _ _ _ fact467 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact469 : LocallyCompactSpace (sp27) :=
  propLogic53 _ _ _ Shared03.fact111 Shared00.fact643 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact470 : LocallyCompactSpace (sp6) :=
  propLogic53 _ _ _ Shared03.fact108 fact469 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact471 : PrespectralSpace (sp27) :=
  propLogic53 _ _ _ Shared03.fact1058 Shared00.fact635 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact472 : PrespectralSpace (sp6) :=
  propLogic53 _ _ _ Shared03.fact409 fact471 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact473 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic51 _ _ _ Shared00.fact632 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact474 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic51 _ _ _ fact473 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact475 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic52 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact476 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic51 _ _ _ fact475 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact477 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic52 _ _ _ Shared03.fact417 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact478 : ¬(Finite (sp6)) :=
  propLogic52 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact479 : ¬(Countable (sp27)) :=
  propLogic51 _ _ _ Shared00.fact637 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact480 : ¬(Countable (sp6)) :=
  propLogic51 _ _ _ fact479 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact481 : FirstCountableTopology (sp27) :=
  propLogic53 _ _ _ Shared03.fact1063 Shared00.fact641 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact482 : FirstCountableTopology (sp6) :=
  propLogic53 _ _ _ Shared03.fact411 fact481 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact483 : SecondCountableTopology (sp27) :=
  propLogic53 _ _ _ Shared03.fact1077 Shared00.fact647 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact484 : SecondCountableTopology (sp6) :=
  propLogic53 _ _ _ Shared03.fact410 fact483 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact485 : ¬(BaireSpace (sp27)) :=
  propLogic51 _ _ _ Shared00.fact630 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact486 : ¬(BaireSpace (sp6)) :=
  propLogic51 _ _ _ fact485 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact487 : T0Space (sp27) :=
  propLogic53 _ _ _ Shared03.fact174 Shared00.fact652 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact488 : T0Space (sp6) :=
  propLogic53 _ _ _ Shared03.fact72 fact487 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact489 : TopologyByExample.TDSpace (sp27) :=
  propLogic53 _ _ _ Shared02.fact412 Shared00.fact651 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact490 : ¬(T1Space (sp27)) :=
  propLogic52 _ _ _ Shared03.fact1084 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact491 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic52 _ _ _ Shared03.fact1069 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact492 : ¬(T2Space (sp27)) :=
  propLogic52 _ _ _ Shared03.fact1089 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact493 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic51 _ _ _ Shared00.fact627 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact494 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic52 _ _ _ Shared03.fact1068 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact495 : ¬(Finite (sp27)) :=
  propLogic52 _ _ _ Shared03.fact1061 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact496 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic45 _ _ _ Shared03.fact604 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact497 : ¬(T1Space (sp11)) :=
  propLogic45 _ _ _ Shared03.fact606 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact498 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic45 _ _ _ Shared03.fact599 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact499 : ¬(T2Space (sp11)) :=
  propLogic45 _ _ _ Shared03.fact608 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact500 : TopologyByExample.DSpace (sp52) :=
  propLogic63 _ _ _ Shared03.fact1074 Shared02.fact620 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact501 : TopologyByExample.DSpace (sp11) :=
  propLogic47 _ _ _ Shared03.fact595 fact500 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact502 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic45 _ _ _ Shared03.fact609 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact503 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic45 _ _ _ Shared03.fact603 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact504 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic45 _ _ _ Shared03.fact584 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact505 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic45 _ _ _ Shared03.fact601 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact506 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic45 _ _ _ Shared03.fact585 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact507 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic45 _ _ _ Shared03.fact587 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact508 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic63 _ _ _ Shared03.fact112 Shared03.fact718 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact509 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic47 _ _ _ Shared03.fact593 fact508 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition510 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1075 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1075
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition511 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1077 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1077
private theorem fact512 : ¬(CompactSpace (sp52)) :=
  have _h1076 : Nonempty TopologyByExample.KhalimskyLine := condition510
  have _h1078 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition511
  propLogic50 _ _ _ Shared03.fact102 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact513 : ¬(CompactSpace (sp11)) :=
  propLogic40 _ _ _ fact512 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact514 : LocallyCompactSpace (sp52) :=
  propLogic63 _ _ _ Shared03.fact111 Shared03.fact678 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact515 : LocallyCompactSpace (sp11) :=
  propLogic47 _ _ _ Shared03.fact600 fact514 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact516 : PrespectralSpace (sp52) :=
  propLogic63 _ _ _ Shared03.fact1058 Shared03.fact677 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact517 : PrespectralSpace (sp11) :=
  propLogic47 _ _ _ Shared03.fact592 fact516 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact518 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h1091 : Nonempty TopologyByExample.KhalimskyLine := condition510
  have _h1092 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition511
  propLogic85 _ _ _ _ _ Shared03.fact684 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact519 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic40 _ _ _ fact518 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact520 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h1097 : Nonempty TopologyByExample.KhalimskyLine := condition510
  have _h1098 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition511
  propLogic49 _ _ _ Shared03.fact721 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact521 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic40 _ _ _ fact520 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact522 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic45 _ _ _ Shared03.fact612 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact523 : ¬(Finite (sp11)) :=
  propLogic45 _ _ _ Shared03.fact596 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact524 : ¬(Countable (sp52)) :=
  have _h1107 : Nonempty TopologyByExample.KhalimskyLine := condition510
  have _h1108 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition511
  propLogic49 _ _ _ Shared02.fact742 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact525 : ¬(Countable (sp11)) :=
  propLogic40 _ _ _ fact524 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact526 : FirstCountableTopology (sp52) :=
  propLogic63 _ _ _ Shared03.fact1063 Shared03.fact691 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact527 : FirstCountableTopology (sp11) :=
  propLogic47 _ _ _ Shared03.fact597 fact526 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact528 : SecondCountableTopology (sp52) :=
  propLogic63 _ _ _ Shared03.fact1077 Shared03.fact690 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact529 : SecondCountableTopology (sp11) :=
  propLogic47 _ _ _ Shared03.fact602 fact528 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact530 : ¬(BaireSpace (sp11)) :=
  propLogic45 _ _ _ Shared03.fact586 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact531 : T0Space (sp52) :=
  propLogic63 _ _ _ Shared03.fact174 Shared03.fact706 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact532 : T0Space (sp11) :=
  propLogic47 _ _ _ Shared03.fact605 fact531 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact533 : TopologyByExample.TDSpace (sp35) :=
  propLogic53 _ _ _ Shared02.fact412 Shared02.fact757 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact534 : ¬(T1Space (sp35)) :=
  propLogic52 _ _ _ Shared03.fact1084 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact535 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic52 _ _ _ Shared03.fact1069 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact536 : ¬(T2Space (sp35)) :=
  propLogic52 _ _ _ Shared03.fact1089 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact537 : TopologyByExample.DSpace (sp35) :=
  propLogic53 _ _ _ Shared03.fact1074 Shared02.fact744 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact538 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic51 _ _ _ Shared02.fact762 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact539 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic51 _ _ _ Shared02.fact755 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact540 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic51 _ _ _ Shared02.fact734 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact541 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic51 _ _ _ Shared02.fact753 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact542 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic51 _ _ _ Shared02.fact735 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact543 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic51 _ _ _ Shared02.fact737 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact544 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic53 _ _ _ Shared03.fact112 Shared02.fact741 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact545 : ¬(CompactSpace (sp35)) :=
  propLogic52 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact546 : LocallyCompactSpace (sp35) :=
  propLogic53 _ _ _ Shared03.fact111 Shared02.fact750 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact547 : PrespectralSpace (sp35) :=
  propLogic53 _ _ _ Shared03.fact1058 Shared02.fact740 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact548 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic51 _ _ _ Shared02.fact738 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact549 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic52 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact550 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic52 _ _ _ Shared03.fact1068 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact551 : ¬(Finite (sp35)) :=
  propLogic52 _ _ _ Shared03.fact1061 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact552 : ¬(Countable (sp35)) :=
  propLogic51 _ _ _ Shared02.fact743 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact553 : FirstCountableTopology (sp35) :=
  propLogic53 _ _ _ Shared03.fact1063 Shared02.fact747 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact554 : SecondCountableTopology (sp35) :=
  propLogic53 _ _ _ Shared03.fact1077 Shared02.fact754 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact555 : ¬(BaireSpace (sp35)) :=
  propLogic51 _ _ _ Shared02.fact736 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact556 : T0Space (sp35) :=
  propLogic53 _ _ _ Shared03.fact174 Shared02.fact758 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact557 : TopologyByExample.TDSpace (sp62) :=
  propLogic47 _ _ _ Shared01.fact933 Shared03.fact569 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact558 : ¬(T1Space (sp62)) :=
  propLogic40 _ _ _ Shared03.fact1182 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact559 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic40 _ _ _ Shared03.fact1167 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact560 : ¬(T2Space (sp62)) :=
  propLogic40 _ _ _ Shared03.fact1184 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact561 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic40 _ _ _ Shared03.fact131 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact562 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic40 _ _ _ Shared03.fact1177 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact563 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic40 _ _ _ Shared03.fact1178 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact564 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic45 _ _ _ Shared01.fact889 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact565 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic45 _ _ _ Shared01.fact934 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact566 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic45 _ _ _ Shared01.fact896 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact567 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic45 _ _ _ Shared01.fact895 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact568 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic45 _ _ _ Shared01.fact910 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact569 : ¬(CompactSpace (sp62)) :=
  propLogic45 _ _ _ Shared01.fact930 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact570 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic45 _ _ _ Shared01.fact894 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact571 : ¬(PrespectralSpace (sp62)) :=
  propLogic45 _ _ _ Shared01.fact907 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact572 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic47 _ _ _ Shared01.fact903 Shared03.fact1194 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact573 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic45 _ _ _ Shared01.fact931 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact574 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic45 _ _ _ Shared00.fact358 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact575 : ¬(Finite (sp62)) :=
  propLogic45 _ _ _ Shared01.fact920 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact576 : ¬(Countable (sp62)) :=
  propLogic45 _ _ _ Shared01.fact914 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact577 : FirstCountableTopology (sp62) :=
  propLogic47 _ _ _ Shared01.fact923 Shared03.fact556 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact578 : SecondCountableTopology (sp62) :=
  propLogic47 _ _ _ Shared01.fact922 Shared03.fact1174 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact579 : ¬(BaireSpace (sp62)) :=
  propLogic40 _ _ _ Shared03.fact530 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact580 : T0Space (sp62) :=
  propLogic47 _ _ _ Shared01.fact945 Shared03.fact177 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact581 : TopologyByExample.TDSpace (sp38) :=
  propLogic11 _ _ fact557 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition582 : Nonempty (sp62) := by
  have h1225 : Nonempty TopologyByExample.NatUpperSpace := condition26
  let : Nonempty TopologyByExample.NatUpperSpace := h1225
  have h1224 : Nonempty (sp62) := inferInstance
  exact h1224
private theorem fact583 : ¬(T1Space (sp38)) :=
  have _h1226 : Nonempty (sp62) := condition582
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact584 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h1229 : Nonempty (sp62) := condition582
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact585 : ¬(T2Space (sp38)) :=
  have _h1232 : Nonempty (sp62) := condition582
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact586 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic9 _ _ fact561 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact587 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic9 _ _ fact562 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact588 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic9 _ _ fact563 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact589 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic9 _ _ fact564 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact590 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic9 _ _ fact565 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact591 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic9 _ _ fact566 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact592 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic9 _ _ fact567 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact593 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic9 _ _ fact568 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact594 : CompactSpace (sp38) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact595 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic9 _ _ fact570 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact596 : ¬(PrespectralSpace (sp38)) :=
  propLogic9 _ _ fact571 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact597 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic11 _ _ fact572 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact598 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic9 _ _ fact573 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact599 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h1261 : Nonempty (sp62) := condition582
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact600 : ¬(Finite (sp38)) :=
  propLogic9 _ _ fact575 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact601 : ¬(Countable (sp38)) :=
  propLogic9 _ _ fact576 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact602 : FirstCountableTopology (sp38) :=
  propLogic11 _ _ fact577 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact603 : SecondCountableTopology (sp38) :=
  propLogic11 _ _ fact578 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact604 : ¬(BaireSpace (sp38)) :=
  propLogic9 _ _ fact579 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact605 : T0Space (sp38) :=
  propLogic11 _ _ fact580 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact606 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact607 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1278 : Nonempty TopologyByExample.KirchSpace := condition162
  propLogic3 _ _ fact160 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact608 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic39 _ _ _ fact606 fact607 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact609 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic6 _ _ _ fact126 fact608 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact610 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic30 _ _ _ fact127 fact609 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact611 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic26 _ _ _ fact125 fact151 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact612 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact611 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact613 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact612 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact614 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact613 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact615 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic25 _ _ _ fact137 fact612 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact616 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact617 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic120 _ _ _ _ fact616 fact125 fact151 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact618 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact617 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact619 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact612 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact620 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact618 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact621 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic121 _ _ _ fact160 fact607 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact622 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic6 _ _ _ fact165 fact621 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact623 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic16 _ _ _ fact156 fact616 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact624 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic52 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact625 : ¬(T1Space (sp16)) :=
  propLogic52 _ _ _ Shared03.fact414 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact626 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic52 _ _ _ Shared03.fact412 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact627 : ¬(T2Space (sp16)) :=
  propLogic52 _ _ _ Shared03.fact415 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact628 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact593 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact629 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic51 _ _ _ fact628 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact630 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact610 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact631 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic51 _ _ _ fact630 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact632 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact606 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact633 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic51 _ _ _ fact632 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact634 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic52 _ _ _ Shared03.fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact635 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact604 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact636 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic51 _ _ _ fact635 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact637 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact575 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact638 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic51 _ _ _ fact637 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact639 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact581 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact640 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic51 _ _ _ fact639 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact641 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic53 _ _ _ Shared03.fact112 Shared01.fact591 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact642 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic53 _ _ _ Shared03.fact109 fact641 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact643 : ¬(CompactSpace (sp42)) :=
  propLogic52 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact644 : ¬(CompactSpace (sp16)) :=
  propLogic51 _ _ _ fact643 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact645 : LocallyCompactSpace (sp42) :=
  propLogic53 _ _ _ Shared03.fact111 Shared01.fact601 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact646 : LocallyCompactSpace (sp16) :=
  propLogic53 _ _ _ Shared03.fact108 fact645 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact647 : PrespectralSpace (sp42) :=
  propLogic53 _ _ _ Shared03.fact1058 Shared01.fact588 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact648 : PrespectralSpace (sp16) :=
  propLogic53 _ _ _ Shared03.fact409 fact647 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact649 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic53 _ _ _ Shared03.fact92 Shared01.fact584 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact650 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic53 _ _ _ Shared03.fact91 fact649 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact651 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic52 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact652 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic51 _ _ _ fact651 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact653 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic52 _ _ _ Shared03.fact417 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact654 : ¬(Finite (sp16)) :=
  propLogic52 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact655 : Countable (sp42) :=
  propLogic53 _ _ _ Shared03.fact124 Shared01.fact592 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact656 : Countable (sp16) :=
  propLogic53 _ _ _ Shared03.fact123 fact655 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact657 : FirstCountableTopology (sp42) :=
  propLogic53 _ _ _ Shared03.fact1063 Shared01.fact600 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact658 : FirstCountableTopology (sp16) :=
  propLogic53 _ _ _ Shared03.fact411 fact657 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact659 : SecondCountableTopology (sp42) :=
  propLogic53 _ _ _ Shared03.fact1077 Shared01.fact605 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact660 : SecondCountableTopology (sp16) :=
  propLogic53 _ _ _ Shared03.fact410 fact659 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact661 : ¬(BaireSpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact580 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact662 : ¬(BaireSpace (sp16)) :=
  propLogic51 _ _ _ fact661 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact663 : T0Space (sp42) :=
  propLogic53 _ _ _ Shared03.fact174 Shared01.fact609 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact664 : T0Space (sp16) :=
  propLogic53 _ _ _ Shared03.fact72 fact663 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact665 : TopologyByExample.TDSpace (sp42) :=
  propLogic53 _ _ _ Shared02.fact412 Shared01.fact607 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact666 : ¬(T1Space (sp42)) :=
  propLogic52 _ _ _ Shared03.fact1084 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact667 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic52 _ _ _ Shared03.fact1069 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact668 : ¬(T2Space (sp42)) :=
  propLogic52 _ _ _ Shared03.fact1089 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact669 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic51 _ _ _ Shared01.fact568 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact670 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic52 _ _ _ Shared03.fact1068 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact671 : ¬(Finite (sp42)) :=
  propLogic52 _ _ _ Shared03.fact1061 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact672 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic51 _ _ _ Shared03.fact604 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact673 : ¬(T1Space (sp40)) :=
  propLogic52 _ _ _ Shared03.fact1084 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact674 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic52 _ _ _ Shared03.fact1069 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact675 : ¬(T2Space (sp40)) :=
  propLogic52 _ _ _ Shared03.fact1089 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact676 : TopologyByExample.DSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact1074 Shared03.fact595 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact677 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic51 _ _ _ Shared03.fact609 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact678 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic51 _ _ _ Shared03.fact603 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact679 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic51 _ _ _ Shared03.fact584 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact680 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic51 _ _ _ Shared03.fact601 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact681 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic51 _ _ _ Shared03.fact585 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact682 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic51 _ _ _ Shared03.fact587 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact683 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact112 Shared03.fact593 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact684 : ¬(CompactSpace (sp40)) :=
  propLogic52 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact685 : LocallyCompactSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact111 Shared03.fact600 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact686 : PrespectralSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact1058 Shared03.fact592 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact687 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact92 Shared03.fact589 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact688 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic52 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact689 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic52 _ _ _ Shared03.fact1068 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact690 : ¬(Finite (sp40)) :=
  propLogic52 _ _ _ Shared03.fact1061 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact691 : Countable (sp40) :=
  propLogic53 _ _ _ Shared03.fact124 Shared03.fact594 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact692 : FirstCountableTopology (sp40) :=
  propLogic53 _ _ _ Shared03.fact1063 Shared03.fact597 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact693 : SecondCountableTopology (sp40) :=
  propLogic53 _ _ _ Shared03.fact1077 Shared03.fact602 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact694 : ¬(BaireSpace (sp40)) :=
  propLogic51 _ _ _ Shared03.fact586 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact695 : T0Space (sp40) :=
  propLogic53 _ _ _ Shared03.fact174 Shared03.fact605 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact696 : TopologyByExample.TDSpace (sp68) :=
  propLogic48 _ _ _ Shared02.fact412 Shared03.fact513 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact697 : ¬(T1Space (sp68)) :=
  propLogic50 _ _ _ Shared03.fact1084 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact698 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic49 _ _ _ Shared03.fact598 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact699 : ¬(T2Space (sp68)) :=
  propLogic49 _ _ _ Shared03.fact607 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact700 : TopologyByExample.DSpace (sp68) :=
  propLogic48 _ _ _ Shared03.fact1074 Shared03.fact481 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact701 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic49 _ _ _ Shared03.fact482 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact702 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic49 _ _ _ Shared03.fact483 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact703 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic49 _ _ _ Shared03.fact478 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact704 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic49 _ _ _ Shared03.fact514 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact705 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic49 _ _ _ Shared03.fact485 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact706 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic49 _ _ _ Shared03.fact484 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact707 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic48 _ _ _ Shared03.fact112 Shared03.fact500 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact708 : ¬(CompactSpace (sp68)) :=
  propLogic50 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact709 : LocallyCompactSpace (sp68) :=
  propLogic48 _ _ _ Shared03.fact111 Shared03.fact499 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact710 : PrespectralSpace (sp68) :=
  propLogic48 _ _ _ Shared03.fact1058 Shared03.fact497 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact711 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic48 _ _ _ Shared03.fact92 Shared03.fact495 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact712 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic50 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact713 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic49 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact714 : ¬(Finite (sp68)) :=
  propLogic49 _ _ _ Shared03.fact506 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact715 : Countable (sp68) :=
  propLogic48 _ _ _ Shared03.fact124 Shared03.fact487 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact716 : FirstCountableTopology (sp68) :=
  propLogic48 _ _ _ Shared03.fact1063 Shared03.fact509 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact717 : SecondCountableTopology (sp68) :=
  propLogic48 _ _ _ Shared03.fact1077 Shared03.fact508 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact718 : ¬(BaireSpace (sp68)) :=
  propLogic49 _ _ _ Shared03.fact491 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact719 : T0Space (sp68) :=
  propLogic48 _ _ _ Shared03.fact174 Shared03.fact519 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact720 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic52 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact721 : ¬(T1Space (sp30)) :=
  propLogic52 _ _ _ Shared03.fact414 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact722 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic52 _ _ _ Shared03.fact412 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact723 : ¬(T2Space (sp30)) :=
  propLogic52 _ _ _ Shared03.fact415 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact724 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic51 _ _ _ Shared00.fact919 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact725 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic51 _ _ _ Shared00.fact933 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact726 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic51 _ _ _ Shared00.fact929 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact727 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic52 _ _ _ Shared03.fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact728 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic53 _ _ _ Shared03.fact413 Shared00.fact927 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact729 : TopologyByExample.BSpace (sp60) :=
  propLogic47 _ _ _ Shared03.fact1057 Shared03.fact528 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact730 : TopologyByExample.BSpace (sp30) :=
  propLogic53 _ _ _ Shared03.fact106 fact729 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact731 : TopologyByExample.CSpace (sp60) :=
  propLogic47 _ _ _ Shared03.fact1073 Shared03.fact534 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact732 : TopologyByExample.CSpace (sp30) :=
  propLogic53 _ _ _ Shared03.fact107 fact731 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact733 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic53 _ _ _ Shared03.fact109 Shared00.fact918 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact734 : ¬(CompactSpace (sp30)) :=
  propLogic51 _ _ _ Shared00.fact916 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact735 : LocallyCompactSpace (sp30) :=
  propLogic53 _ _ _ Shared03.fact108 Shared00.fact923 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact736 : PrespectralSpace (sp30) :=
  propLogic53 _ _ _ Shared03.fact409 Shared00.fact917 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact737 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic47 _ _ _ Shared03.fact92 Shared03.fact1194 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact738 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic53 _ _ _ Shared03.fact91 fact737 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact739 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic51 _ _ _ Shared00.fact924 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact740 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic52 _ _ _ Shared03.fact417 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact741 : ¬(Finite (sp30)) :=
  propLogic52 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact742 : Countable (sp60) :=
  propLogic47 _ _ _ Shared03.fact124 Shared03.fact126 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact743 : Countable (sp30) :=
  propLogic53 _ _ _ Shared03.fact123 fact742 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact744 : FirstCountableTopology (sp30) :=
  propLogic53 _ _ _ Shared03.fact411 Shared00.fact921 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact745 : SecondCountableTopology (sp30) :=
  propLogic53 _ _ _ Shared03.fact410 Shared00.fact928 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact746 : ¬(BaireSpace (sp30)) :=
  propLogic51 _ _ _ Shared00.fact915 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact747 : T0Space (sp30) :=
  propLogic53 _ _ _ Shared03.fact72 Shared00.fact930 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact748 : TopologyByExample.TDSpace (sp60) :=
  propLogic47 _ _ _ Shared02.fact412 Shared03.fact569 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact749 : AlexandrovDiscrete (sp60) :=
  propLogic47 _ _ _ Shared03.fact110 Shared03.fact116 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact750 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic9 _ _ fact672 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition751 : Nonempty (sp40) := by
  have h1564 : Nonempty TopologyByExample.KhalimskyLine := condition510
  let : Nonempty TopologyByExample.KhalimskyLine := h1564
  have h1563 : Nonempty (sp40) := inferInstance
  exact h1563
private theorem fact752 : ¬(T1Space (sp19)) :=
  have _h1565 : Nonempty (sp40) := condition751
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact753 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h1568 : Nonempty (sp40) := condition751
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact754 : ¬(T2Space (sp19)) :=
  have _h1571 : Nonempty (sp40) := condition751
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact755 : TopologyByExample.DSpace (sp19) :=
  propLogic11 _ _ fact676 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact756 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic9 _ _ fact677 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact757 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic9 _ _ fact678 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact758 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic9 _ _ fact679 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact759 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic9 _ _ fact680 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact760 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic9 _ _ fact681 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact761 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic9 _ _ fact682 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact762 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic11 _ _ fact683 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact763 : CompactSpace (sp19) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact764 : LocallyCompactSpace (sp19) :=
  propLogic11 _ _ fact685 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact765 : PrespectralSpace (sp19) :=
  propLogic11 _ _ fact686 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact766 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic11 _ _ fact687 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact767 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic9 _ _ fact688 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact768 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h1600 : Nonempty (sp40) := condition751
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact769 : ¬(Finite (sp19)) :=
  propLogic9 _ _ fact690 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact770 : Countable (sp19) :=
  propLogic11 _ _ fact691 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact771 : FirstCountableTopology (sp19) :=
  propLogic11 _ _ fact692 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact772 : SecondCountableTopology (sp19) :=
  propLogic11 _ _ fact693 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact773 : ¬(BaireSpace (sp19)) :=
  propLogic9 _ _ fact694 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact774 : T0Space (sp19) :=
  propLogic11 _ _ fact695 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact775 : TopologyByExample.TDSpace (sp46) :=
  propLogic11 _ _ fact696 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition776 : Nonempty (sp68) := by
  have h1618 : Nonempty TopologyByExample.KhalimskyLine := condition510
  let : Nonempty TopologyByExample.KhalimskyLine := h1618
  have h1617 : Nonempty (sp68) := inferInstance
  exact h1617
private theorem fact777 : ¬(T1Space (sp46)) :=
  have _h1619 : Nonempty (sp68) := condition776
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact778 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1622 : Nonempty (sp68) := condition776
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact779 : ¬(T2Space (sp46)) :=
  have _h1625 : Nonempty (sp68) := condition776
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact780 : TopologyByExample.DSpace (sp46) :=
  propLogic11 _ _ fact700 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact781 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic9 _ _ fact701 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact782 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic9 _ _ fact702 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact783 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic9 _ _ fact703 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact784 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic9 _ _ fact704 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact785 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic9 _ _ fact705 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact786 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic9 _ _ fact706 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact787 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic11 _ _ fact707 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact788 : CompactSpace (sp46) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact789 : LocallyCompactSpace (sp46) :=
  propLogic11 _ _ fact709 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact790 : PrespectralSpace (sp46) :=
  propLogic11 _ _ fact710 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact791 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic11 _ _ fact711 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact792 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic9 _ _ fact712 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact793 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1654 : Nonempty (sp68) := condition776
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact794 : ¬(Finite (sp46)) :=
  propLogic9 _ _ fact714 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact795 : Countable (sp46) :=
  propLogic11 _ _ fact715 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact796 : FirstCountableTopology (sp46) :=
  propLogic11 _ _ fact716 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact797 : SecondCountableTopology (sp46) :=
  propLogic11 _ _ fact717 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact798 : ¬(BaireSpace (sp46)) :=
  propLogic9 _ _ fact718 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact799 : T0Space (sp46) :=
  propLogic11 _ _ fact719 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact800 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic9 _ _ fact720 («conditional_rule.open-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition801 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1672 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition802 : Nonempty (sp30) := by
  have h1673 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  let : Nonempty TopologyByExample.NatTopScottSpace := h1673
  have h1671 : Nonempty (sp30) := inferInstance
  exact h1671
private theorem fact803 : ¬(T1Space (sp10)) :=
  have _h1674 : Nonempty (sp30) := condition802
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp30)))
private theorem fact804 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1677 : Nonempty (sp30) := condition802
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp30)))
private theorem fact805 : ¬(T2Space (sp10)) :=
  have _h1680 : Nonempty (sp30) := condition802
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp30)))
private theorem fact806 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic9 _ _ fact724 («conditional_rule.open-extension-d-space» (X := (sp30)))
private theorem fact807 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic9 _ _ fact725 («conditional_rule.open-extension-well-filtered» (X := (sp30)))
private theorem fact808 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic9 _ _ fact726 («conditional_rule.open-extension-sober» (X := (sp30)))
private theorem fact809 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic9 _ _ fact727 («conditional_rule.open-extension-alexandrov» (X := (sp30)))
private theorem fact810 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic11 _ _ fact728 («conditional_rule.open-extension-scott» (X := (sp30)))
private theorem fact811 : TopologyByExample.BSpace (sp10) :=
  propLogic11 _ _ fact730 («conditional_rule.open-extension-b-space» (X := (sp30)))
private theorem fact812 : TopologyByExample.CSpace (sp10) :=
  propLogic11 _ _ fact732 («conditional_rule.open-extension-c-space» (X := (sp30)))
private theorem fact813 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic11 _ _ fact733 («conditional_rule.open-extension-core-compact» (X := (sp30)))
private theorem fact814 : CompactSpace (sp10) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp30)))
private theorem fact815 : LocallyCompactSpace (sp10) :=
  propLogic11 _ _ fact735 («conditional_rule.open-extension-locally-compact» (X := (sp30)))
private theorem fact816 : PrespectralSpace (sp10) :=
  propLogic11 _ _ fact736 («conditional_rule.open-extension-compact-open-basis» (X := (sp30)))
private theorem fact817 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic11 _ _ fact738 («conditional_rule.open-extension-coherent» (X := (sp30)))
private theorem fact818 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic9 _ _ fact739 («conditional_rule.open-extension-noetherian» (X := (sp30)))
private theorem fact819 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1709 : Nonempty (sp30) := condition802
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact820 : ¬(Finite (sp10)) :=
  propLogic9 _ _ fact741 («conditional_rule.open-extension-finite» (X := (sp30)))
private theorem fact821 : Countable (sp10) :=
  propLogic11 _ _ fact743 («conditional_rule.open-extension-countable» (X := (sp30)))
private theorem fact822 : FirstCountableTopology (sp10) :=
  propLogic11 _ _ fact744 («conditional_rule.open-extension-first-countable» (X := (sp30)))
private theorem fact823 : SecondCountableTopology (sp10) :=
  propLogic11 _ _ fact745 («conditional_rule.open-extension-second-countable» (X := (sp30)))
private theorem fact824 : ¬(BaireSpace (sp10)) :=
  propLogic9 _ _ fact746 («conditional_rule.open-extension-baire» (X := (sp30)))
private theorem fact825 : T0Space (sp10) :=
  propLogic11 _ _ fact747 («conditional_rule.open-extension-t0» (X := (sp30)))
private theorem fact826 : TopologyByExample.TDSpace (sp33) :=
  propLogic11 _ _ fact748 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition827 : Nonempty (sp60) := by
  have h1727 : Nonempty TopologyByExample.KhalimskyLine := condition510
  let : Nonempty TopologyByExample.KhalimskyLine := h1727
  have h1726 : Nonempty (sp60) := inferInstance
  exact h1726
private theorem fact828 : ¬(T1Space (sp33)) :=
  have _h1728 : Nonempty (sp60) := condition827
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact829 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h1731 : Nonempty (sp60) := condition827
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact830 : ¬(T2Space (sp33)) :=
  have _h1734 : Nonempty (sp60) := condition827
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact831 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic9 _ _ Shared00.fact919 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact832 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic9 _ _ Shared00.fact933 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact833 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic9 _ _ Shared00.fact929 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact834 : AlexandrovDiscrete (sp33) :=
  propLogic11 _ _ fact749 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact835 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic11 _ _ Shared00.fact927 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact836 : TopologyByExample.BSpace (sp33) :=
  propLogic11 _ _ fact729 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact837 : TopologyByExample.CSpace (sp33) :=
  propLogic11 _ _ fact731 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact838 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic11 _ _ Shared00.fact918 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact839 : CompactSpace (sp33) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact840 : LocallyCompactSpace (sp33) :=
  propLogic11 _ _ Shared00.fact923 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact841 : PrespectralSpace (sp33) :=
  propLogic11 _ _ Shared00.fact917 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact842 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic11 _ _ fact737 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact843 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic9 _ _ Shared00.fact924 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact844 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h1763 : Nonempty (sp60) := condition827
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact845 : ¬(Finite (sp33)) :=
  propLogic9 _ _ Shared00.fact920 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact846 : Countable (sp33) :=
  propLogic11 _ _ fact742 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact847 : FirstCountableTopology (sp33) :=
  propLogic11 _ _ Shared00.fact921 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact848 : SecondCountableTopology (sp33) :=
  propLogic11 _ _ Shared00.fact928 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact849 : ¬(BaireSpace (sp33)) :=
  propLogic9 _ _ Shared00.fact915 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact850 : T0Space (sp33) :=
  propLogic11 _ _ Shared00.fact930 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact851 : TopologyByExample.TDSpace (sp5) :=
  propLogic11 _ _ Shared02.fact1234 («conditional_rule.closed-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition852 : Nonempty (sp70) := by
  have h1781 : Nonempty (sp70) := inferInstance
  exact h1781
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition853 : Nonempty (sp24) := by
  have h1782 : Nonempty (sp70) := condition852
  let : Nonempty (sp70) := h1782
  have h1780 : Nonempty (sp24) := inferInstance
  exact h1780
private theorem fact854 : ¬(T1Space (sp5)) :=
  have _h1783 : Nonempty (sp24) := condition853
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp24)))
private theorem fact855 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1786 : Nonempty (sp24) := condition853
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp24)))
private theorem fact856 : ¬(T2Space (sp5)) :=
  have _h1789 : Nonempty (sp24) := condition853
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp24)))
private theorem fact857 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic9 _ _ Shared02.fact1229 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact858 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic9 _ _ fact32 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact859 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic9 _ _ fact34 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact860 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic8 _ _ fact37 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact861 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic90 _ _ _ fact39 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact862 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic9 _ _ fact50 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact863 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic9 _ _ fact52 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact864 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic11 _ _ Shared02.fact1226 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact865 : ¬(CompactSpace (sp5)) :=
  propLogic9 _ _ fact54 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact866 : LocallyCompactSpace (sp5) :=
  propLogic11 _ _ fact56 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact867 : ¬(PrespectralSpace (sp5)) :=
  propLogic9 _ _ fact57 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact868 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic9 _ _ fact59 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact869 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic9 _ _ fact64 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact870 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1818 : Nonempty (sp24) := condition853
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact871 : ¬(Finite (sp5)) :=
  propLogic9 _ _ fact68 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact872 : ¬(Countable (sp5)) :=
  propLogic9 _ _ fact73 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact873 : ¬(FirstCountableTopology (sp5)) :=
  propLogic9 _ _ fact78 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact874 : ¬(SecondCountableTopology (sp5)) :=
  propLogic9 _ _ fact81 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact875 : BaireSpace (sp5) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact876 : T0Space (sp5) :=
  propLogic11 _ _ Shared02.fact1238 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact877 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic9 _ _ Shared03.fact1223 («conditional_rule.closed-extension-t-d» (X := (sp21)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition878 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1836 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1836
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition879 : Nonempty (sp21) := by
  have h1837 : Nonempty TopologyByExample.SpecRealSpace := condition878
  let : Nonempty TopologyByExample.SpecRealSpace := h1837
  have h1835 : Nonempty (sp21) := inferInstance
  exact h1835
private theorem fact880 : ¬(T1Space (sp4)) :=
  have _h1838 : Nonempty (sp21) := condition879
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp21)))
private theorem fact881 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1841 : Nonempty (sp21) := condition879
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp21)))
private theorem fact882 : ¬(T2Space (sp4)) :=
  have _h1844 : Nonempty (sp21) := condition879
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp21)))
private theorem fact883 : TopologyByExample.DSpace (sp4) :=
  propLogic11 _ _ Shared03.fact1222 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact884 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic9 _ _ fact90 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact885 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic9 _ _ fact92 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact886 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic8 _ _ fact94 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact887 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic90 _ _ _ fact96 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact888 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic9 _ _ fact98 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact889 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic9 _ _ fact100 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact890 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic11 _ _ Shared03.fact1217 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact891 : ¬(CompactSpace (sp4)) :=
  propLogic9 _ _ fact102 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact892 : LocallyCompactSpace (sp4) :=
  propLogic11 _ _ fact104 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact893 : ¬(PrespectralSpace (sp4)) :=
  propLogic9 _ _ fact106 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact894 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic9 _ _ fact108 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact895 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic9 _ _ fact110 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact896 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1873 : Nonempty (sp21) := condition879
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact897 : ¬(Finite (sp4)) :=
  propLogic9 _ _ fact114 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact898 : ¬(Countable (sp4)) :=
  propLogic9 _ _ fact116 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact899 : ¬(FirstCountableTopology (sp4)) :=
  propLogic9 _ _ fact118 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact900 : ¬(SecondCountableTopology (sp4)) :=
  propLogic9 _ _ fact120 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact901 : BaireSpace (sp4) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact902 : T0Space (sp4) :=
  propLogic11 _ _ Shared03.fact1226 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact903 : ¬(TopologyByExample.TDSpace (sp54)) :=
  have _h1888 : Nonempty (sp71) := condition25
  have _h1889 : Nonempty TopologyByExample.SpecRealSpace := condition878
  propLogic40 _ _ _ Shared03.fact664 («conditional_rule.product-t-d» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact904 : ¬(T1Space (sp54)) :=
  have _h1892 : Nonempty (sp71) := condition25
  have _h1893 : Nonempty TopologyByExample.SpecRealSpace := condition878
  propLogic40 _ _ _ Shared03.fact668 («conditional_rule.product-t1» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact905 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1896 : Nonempty (sp71) := condition25
  have _h1897 : Nonempty TopologyByExample.SpecRealSpace := condition878
  propLogic54 _ _ _ Shared02.fact438 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact906 : ¬(T2Space (sp54)) :=
  have _h1900 : Nonempty (sp71) := condition25
  have _h1901 : Nonempty TopologyByExample.SpecRealSpace := condition878
  propLogic45 _ _ _ Shared02.fact442 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact907 : TopologyByExample.DSpace (sp54) :=
  propLogic7 _ _ _ Shared03.fact1219 Shared03.fact650 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact908 : TopologyByExample.SoberSpace (sp54) :=
  propLogic7 _ _ _ Shared02.fact440 Shared03.fact629 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact909 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic2 _ _ fact908 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact910 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h1910 : Nonempty (sp71) := condition25
  have _h1911 : Nonempty TopologyByExample.SpecRealSpace := condition878
  propLogic45 _ _ _ Shared02.fact419 («conditional_rule.product-alexandrov» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact911 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h1914 : Nonempty (sp71) := condition25
  have _h1915 : Nonempty TopologyByExample.SpecRealSpace := condition878
  propLogic46 _ _ _ _ _ Shared02.fact439 («conditional_rule.product-scott-transfers» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact912 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h1918 : Nonempty (sp71) := condition25
  have _h1919 : Nonempty TopologyByExample.SpecRealSpace := condition878
  propLogic45 _ _ _ Shared02.fact418 («conditional_rule.product-b-space» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact913 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h1922 : Nonempty (sp71) := condition25
  have _h1923 : Nonempty TopologyByExample.SpecRealSpace := condition878
  propLogic45 _ _ _ Shared02.fact424 («conditional_rule.product-c-space» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact914 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic7 _ _ _ Shared03.fact1215 Shared03.fact643 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact915 : ¬(CompactSpace (sp54)) :=
  have _h1928 : Nonempty (sp71) := condition25
  have _h1929 : Nonempty TopologyByExample.SpecRealSpace := condition878
  propLogic45 _ _ _ Shared02.fact428 («conditional_rule.product-compact» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact916 : LocallyCompactSpace (sp54) :=
  propLogic7 _ _ _ Shared03.fact1214 Shared03.fact628 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact917 : ¬(PrespectralSpace (sp54)) :=
  have _h1934 : Nonempty (sp71) := condition25
  have _h1935 : Nonempty TopologyByExample.SpecRealSpace := condition878
  propLogic45 _ _ _ Shared02.fact417 («conditional_rule.product-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact918 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h1938 : Nonempty (sp71) := condition25
  have _h1939 : Nonempty TopologyByExample.SpecRealSpace := condition878
  propLogic56 _ _ _ _ _ Shared02.fact425 («conditional_rule.product-coherent-transfers» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact919 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h1942 : Nonempty (sp71) := condition25
  have _h1943 : Nonempty TopologyByExample.SpecRealSpace := condition878
  propLogic45 _ _ _ Shared02.fact436 («conditional_rule.product-noetherian» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact920 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1946 : Nonempty (sp71) := condition25
  have _h1947 : Nonempty TopologyByExample.SpecRealSpace := condition878
  propLogic45 _ _ _ Shared02.fact443 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact921 : ¬(Finite (sp54)) :=
  have _h1950 : Nonempty (sp71) := condition25
  have _h1951 : Nonempty TopologyByExample.SpecRealSpace := condition878
  propLogic45 _ _ _ Shared02.fact437 («conditional_rule.product-finite» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact922 : ¬(Countable (sp54)) :=
  have _h1954 : Nonempty (sp71) := condition25
  have _h1955 : Nonempty TopologyByExample.SpecRealSpace := condition878
  propLogic45 _ _ _ Shared02.fact434 («conditional_rule.product-countable» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact923 : ¬(FirstCountableTopology (sp54)) :=
  have _h1958 : Nonempty (sp71) := condition25
  propLogic18 _ _ Shared03.fact906 («conditional_rule.product-first-countable-second-factor» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact924 : ¬(SecondCountableTopology (sp54)) :=
  have _h1961 : Nonempty (sp71) := condition25
  propLogic18 _ _ Shared03.fact913 («conditional_rule.product-second-countable-second-factor» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact925 : BaireSpace (sp54) :=
  have _h1964 : Nonempty (sp71) := condition25
  have _h1965 : Nonempty TopologyByExample.SpecRealSpace := condition878
  propLogic57 _ _ _ _ _ _ _ Shared02.fact421 Shared03.fact628 Shared03.fact630 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact926 : T0Space (sp54) :=
  propLogic7 _ _ _ Shared03.fact1224 Shared03.fact649 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact927 : TopologyByExample.TDSpace (sp47) :=
  propLogic7 _ _ _ Shared03.fact327 Shared02.fact666 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition928 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1973 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1973
private theorem fact929 : ¬(T1Space (sp47)) :=
  have _h1972 : Nonempty (sp70) := condition852
  have _h1974 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic40 _ _ _ Shared01.fact206 («conditional_rule.product-t1» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact930 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1977 : Nonempty (sp70) := condition852
  have _h1978 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic83 _ _ _ Shared01.fact200 («conditional_rule.product-kc-space-factors» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact931 : ¬(T2Space (sp47)) :=
  have _h1981 : Nonempty (sp70) := condition852
  have _h1982 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic40 _ _ _ Shared01.fact207 («conditional_rule.product-t2» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact932 : TopologyByExample.DSpace (sp70) :=
  propLogic1 _ _ Shared03.fact326 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp70)))
private theorem fact933 : TopologyByExample.DSpace (sp47) :=
  propLogic7 _ _ _ fact932 Shared02.fact640 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact934 : TopologyByExample.SoberSpace (sp70) :=
  propLogic79 _ _ _ _ _ _ _ _ _ _ Shared03.fact319 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact935 : TopologyByExample.SoberSpace (sp47) :=
  propLogic7 _ _ _ fact934 Shared02.fact641 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact936 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic2 _ _ fact935 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp47)))
private theorem fact937 : ¬(AlexandrovDiscrete (sp47)) :=
  have _h1995 : Nonempty (sp70) := condition852
  have _h1996 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ fact36 («conditional_rule.product-alexandrov» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact938 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  have _h1999 : Nonempty (sp70) := condition852
  have _h2000 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic46 _ _ _ _ _ fact38 («conditional_rule.product-scott-transfers» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact939 : ¬(TopologyByExample.BSpace (sp47)) :=
  have _h2003 : Nonempty (sp70) := condition852
  have _h2004 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ fact49 («conditional_rule.product-b-space» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact940 : ¬(TopologyByExample.CSpace (sp47)) :=
  have _h2007 : Nonempty (sp70) := condition852
  have _h2008 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ fact51 («conditional_rule.product-c-space» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact941 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic7 _ _ _ Shared03.fact324 Shared03.fact1117 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact942 : CompactSpace (sp47) :=
  propLogic7 _ _ _ Shared03.fact317 Shared02.fact647 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact943 : LocallyCompactSpace (sp47) :=
  propLogic7 _ _ _ Shared03.fact323 Shared03.fact1116 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact944 : ¬(PrespectralSpace (sp47)) :=
  have _h2017 : Nonempty (sp70) := condition852
  have _h2018 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ fact48 («conditional_rule.product-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact945 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  have _h2021 : Nonempty (sp70) := condition852
  have _h2022 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic43 _ _ _ _ _ Shared03.fact1106 («conditional_rule.product-coherent-transfers» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact946 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  have _h2025 : Nonempty (sp70) := condition852
  have _h2026 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ fact63 («conditional_rule.product-noetherian» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact947 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h2029 : Nonempty (sp70) := condition852
  have _h2030 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ fact47 («conditional_rule.product-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact948 : ¬(Finite (sp47)) :=
  have _h2033 : Nonempty (sp70) := condition852
  have _h2034 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ fact67 («conditional_rule.product-finite» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact949 : ¬(Countable (sp47)) :=
  have _h2037 : Nonempty (sp70) := condition852
  have _h2038 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ fact72 («conditional_rule.product-countable» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact950 : ¬(FirstCountableTopology (sp47)) :=
  have _h2041 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic18 _ _ fact77 («conditional_rule.product-first-countable-first-factor» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact951 : ¬(SecondCountableTopology (sp47)) :=
  have _h2044 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic18 _ _ fact80 («conditional_rule.product-second-countable-first-factor» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact952 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic7 _ _ _ Shared03.fact319 Shared03.fact320 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
private theorem fact953 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic7 _ _ _ fact952 Shared03.fact320 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact954 : BaireSpace (sp70) :=
  propLogic20 _ _ fact953 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact955 : BaireSpace (sp47) :=
  have _h2053 : Nonempty (sp70) := condition852
  have _h2054 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic57 _ _ _ _ _ _ _ fact954 Shared03.fact1116 Shared02.fact642 («conditional_rule.product-baire-transfers» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact956 : T0Space (sp47) :=
  propLogic7 _ _ _ Shared03.fact329 Shared03.fact1143 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact957 : TopologyByExample.TDSpace (sp58) :=
  propLogic11 _ _ Shared03.fact327 («conditional_rule.open-extension-t-d» (X := (sp70)))
private theorem fact958 : ¬(T1Space (sp58)) :=
  have _h2061 : Nonempty (sp70) := condition852
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp70)))
private theorem fact959 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h2064 : Nonempty (sp70) := condition852
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp70)))
private theorem fact960 : ¬(T2Space (sp58)) :=
  have _h2067 : Nonempty (sp70) := condition852
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp70)))
private theorem fact961 : TopologyByExample.DSpace (sp58) :=
  propLogic11 _ _ fact932 («conditional_rule.open-extension-d-space» (X := (sp70)))
private theorem fact962 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic81 _ _ _ _ _ _ _ _ _ _ Shared03.fact319 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact963 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic11 _ _ fact962 («conditional_rule.open-extension-well-filtered» (X := (sp70)))
private theorem fact964 : TopologyByExample.SoberSpace (sp58) :=
  propLogic11 _ _ fact934 («conditional_rule.open-extension-sober» (X := (sp70)))
private theorem fact965 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic9 _ _ fact36 («conditional_rule.open-extension-alexandrov» (X := (sp70)))
private theorem fact966 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic9 _ _ fact38 («conditional_rule.open-extension-scott» (X := (sp70)))
private theorem fact967 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic9 _ _ fact49 («conditional_rule.open-extension-b-space» (X := (sp70)))
private theorem fact968 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic9 _ _ fact51 («conditional_rule.open-extension-c-space» (X := (sp70)))
private theorem fact969 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic11 _ _ Shared03.fact324 («conditional_rule.open-extension-core-compact» (X := (sp70)))
private theorem fact970 : CompactSpace (sp58) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp70)))
private theorem fact971 : LocallyCompactSpace (sp58) :=
  propLogic11 _ _ Shared03.fact323 («conditional_rule.open-extension-locally-compact» (X := (sp70)))
private theorem fact972 : ¬(PrespectralSpace (sp58)) :=
  propLogic9 _ _ fact48 («conditional_rule.open-extension-compact-open-basis» (X := (sp70)))
private theorem fact973 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic76 _ _ _ _ _ _ _ _ _ _ Shared03.fact319 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact974 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic11 _ _ fact973 («conditional_rule.open-extension-coherent» (X := (sp70)))
private theorem fact975 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic9 _ _ fact63 («conditional_rule.open-extension-noetherian» (X := (sp70)))
private theorem fact976 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h2100 : Nonempty (sp70) := condition852
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact977 : ¬(Finite (sp58)) :=
  propLogic9 _ _ fact67 («conditional_rule.open-extension-finite» (X := (sp70)))
private theorem fact978 : ¬(Countable (sp58)) :=
  propLogic9 _ _ fact72 («conditional_rule.open-extension-countable» (X := (sp70)))
private theorem fact979 : ¬(FirstCountableTopology (sp58)) :=
  propLogic9 _ _ fact77 («conditional_rule.open-extension-first-countable» (X := (sp70)))
private theorem fact980 : ¬(SecondCountableTopology (sp58)) :=
  propLogic9 _ _ fact80 («conditional_rule.open-extension-second-countable» (X := (sp70)))
private theorem fact981 : BaireSpace (sp58) :=
  propLogic11 _ _ fact954 («conditional_rule.open-extension-baire» (X := (sp70)))
private theorem fact982 : T0Space (sp58) :=
  propLogic11 _ _ Shared03.fact329 («conditional_rule.open-extension-t0» (X := (sp70)))
private theorem fact983 : T2Space (sp70) :=
  propLogic106 _ _ _ Shared03.fact319 Shared03.fact320 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact984 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic9 _ _ fact167 («conditional_rule.closed-extension-t-d» (X := (sp29)))
private theorem fact985 : ¬(T1Space (sp8)) :=
  have _h2119 : Nonempty (sp29) := condition241
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact986 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2122 : Nonempty (sp29) := condition241
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact987 : ¬(T2Space (sp8)) :=
  have _h2125 : Nonempty (sp29) := condition241
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact988 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic9 _ _ fact171 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact989 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic9 _ _ fact172 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact990 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic9 _ _ fact173 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact991 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic8 _ _ fact174 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact992 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic90 _ _ _ fact175 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact993 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic9 _ _ fact176 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact994 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic9 _ _ fact177 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact995 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic11 _ _ fact178 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact996 : ¬(CompactSpace (sp8)) :=
  propLogic9 _ _ fact179 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact997 : LocallyCompactSpace (sp8) :=
  propLogic11 _ _ fact180 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact998 : ¬(PrespectralSpace (sp8)) :=
  propLogic9 _ _ fact181 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact999 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic9 _ _ fact182 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1000 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic9 _ _ fact183 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1001 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2154 : Nonempty (sp29) := condition241
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1002 : ¬(Finite (sp8)) :=
  propLogic9 _ _ fact185 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1003 : ¬(Countable (sp8)) :=
  propLogic9 _ _ fact186 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1004 : FirstCountableTopology (sp8) :=
  propLogic11 _ _ fact187 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1005 : ¬(SecondCountableTopology (sp8)) :=
  propLogic9 _ _ fact188 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1006 : BaireSpace (sp8) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1007 : T0Space (sp8) :=
  propLogic11 _ _ fact190 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1008 : TopologyByExample.TDSpace (sp18) :=
  propLogic11 _ _ fact215 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1009 : Nonempty (sp41) := by
  have h2172 : Nonempty TopologyByExample.LongRay := condition240
  let : Nonempty TopologyByExample.LongRay := h2172
  have h2171 : Nonempty (sp41) := inferInstance
  exact h2171
private theorem fact1010 : ¬(T1Space (sp18)) :=
  have _h2173 : Nonempty (sp41) := condition1009
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1011 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2176 : Nonempty (sp41) := condition1009
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1012 : ¬(T2Space (sp18)) :=
  have _h2179 : Nonempty (sp41) := condition1009
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1013 : TopologyByExample.DSpace (sp18) :=
  propLogic11 _ _ fact219 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1014 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic9 _ _ fact220 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1015 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic9 _ _ fact221 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1016 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic8 _ _ fact222 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1017 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic90 _ _ _ fact223 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1018 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic9 _ _ fact224 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1019 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic9 _ _ fact225 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1020 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic11 _ _ fact226 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1021 : ¬(CompactSpace (sp18)) :=
  propLogic9 _ _ fact227 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1022 : LocallyCompactSpace (sp18) :=
  propLogic11 _ _ fact228 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1023 : ¬(PrespectralSpace (sp18)) :=
  propLogic9 _ _ fact229 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1024 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic9 _ _ fact230 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1025 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic9 _ _ fact231 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1026 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2208 : Nonempty (sp41) := condition1009
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1027 : ¬(Finite (sp18)) :=
  propLogic9 _ _ fact233 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1028 : ¬(Countable (sp18)) :=
  propLogic9 _ _ fact234 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1029 : FirstCountableTopology (sp18) :=
  propLogic11 _ _ fact235 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1030 : ¬(SecondCountableTopology (sp18)) :=
  propLogic9 _ _ fact236 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1031 : BaireSpace (sp18) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1032 : T0Space (sp18) :=
  propLogic11 _ _ fact238 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1033 : TopologyByExample.TDSpace (sp55) :=
  propLogic7 _ _ _ Shared03.fact349 Shared02.fact666 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1034 : ¬(T1Space (sp55)) :=
  have _h2225 : Nonempty TopologyByExample.LongRay := condition240
  have _h2226 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic40 _ _ _ Shared01.fact206 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1035 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h2229 : Nonempty TopologyByExample.LongRay := condition240
  have _h2230 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic83 _ _ _ Shared01.fact200 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1036 : ¬(T2Space (sp55)) :=
  have _h2233 : Nonempty TopologyByExample.LongRay := condition240
  have _h2234 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic40 _ _ _ Shared01.fact207 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1037 : TopologyByExample.DSpace (sp55) :=
  propLogic7 _ _ _ Shared03.fact358 Shared02.fact640 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1038 : TopologyByExample.SoberSpace (sp55) :=
  propLogic7 _ _ _ Shared03.fact364 Shared02.fact641 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1039 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic2 _ _ fact1038 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp55)))
private theorem fact1040 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h2243 : Nonempty TopologyByExample.LongRay := condition240
  have _h2244 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ Shared03.fact336 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1041 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h2247 : Nonempty TopologyByExample.LongRay := condition240
  have _h2248 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic46 _ _ _ _ _ Shared03.fact362 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1042 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h2251 : Nonempty TopologyByExample.LongRay := condition240
  have _h2252 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ Shared03.fact343 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1043 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h2255 : Nonempty TopologyByExample.LongRay := condition240
  have _h2256 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ Shared03.fact350 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1044 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic7 _ _ _ Shared03.fact354 Shared03.fact1117 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1045 : ¬(CompactSpace (sp55)) :=
  have _h2261 : Nonempty TopologyByExample.LongRay := condition240
  have _h2262 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ Shared03.fact352 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1046 : LocallyCompactSpace (sp55) :=
  propLogic7 _ _ _ Shared03.fact353 Shared03.fact1116 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1047 : ¬(PrespectralSpace (sp55)) :=
  have _h2267 : Nonempty TopologyByExample.LongRay := condition240
  have _h2268 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ Shared03.fact342 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1048 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h2271 : Nonempty TopologyByExample.LongRay := condition240
  have _h2272 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic43 _ _ _ _ _ Shared03.fact1106 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1049 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h2275 : Nonempty TopologyByExample.LongRay := condition240
  have _h2276 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ Shared03.fact361 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1050 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2279 : Nonempty TopologyByExample.LongRay := condition240
  have _h2280 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ Shared03.fact341 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1051 : ¬(Finite (sp55)) :=
  have _h2283 : Nonempty TopologyByExample.LongRay := condition240
  have _h2284 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ Shared03.fact359 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1052 : ¬(Countable (sp55)) :=
  have _h2287 : Nonempty TopologyByExample.LongRay := condition240
  have _h2288 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic45 _ _ _ Shared03.fact357 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1053 : FirstCountableTopology (sp55) :=
  propLogic7 _ _ _ Shared03.fact360 Shared02.fact656 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1054 : ¬(SecondCountableTopology (sp55)) :=
  have _h2293 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic18 _ _ Shared03.fact363 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1055 : BaireSpace (sp55) :=
  have _h2296 : Nonempty TopologyByExample.LongRay := condition240
  have _h2297 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition928
  propLogic57 _ _ _ _ _ _ _ Shared03.fact348 Shared03.fact1116 Shared02.fact642 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1056 : T0Space (sp55) :=
  propLogic7 _ _ _ Shared03.fact365 Shared03.fact1143 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1057 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic19 _ _ fact239 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact1058 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic19 _ _ fact245 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1059 : ¬(T1Space (sp0)) :=
  propLogic3 _ _ fact1058 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp0)))
private theorem fact1060 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic19 _ _ fact256 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1061 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic3 _ _ fact1060 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1062 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic10 _ («conditional_rule.closed-extension-path-connected» (X := (sp9)))
private theorem fact1063 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have _h2316 : Nonempty (sp29) := condition241
  propLogic13 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp29)))
private theorem fact1064 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic18 _ _ fact1063 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp9)))
private theorem fact1065 : ¬(T2Space (sp0)) :=
  propLogic15 _ _ _ fact1062 fact1064 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1066 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic19 _ _ fact246 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1067 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic19 _ _ fact247 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1068 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic18 _ _ fact248 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1069 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic98 _ _ _ fact249 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1070 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic19 _ _ fact250 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1071 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic19 _ _ fact251 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1072 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic21 _ _ fact252 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1073 : CompactSpace (sp0) :=
  propLogic21 _ _ fact253 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1074 : LocallyCompactSpace (sp0) :=
  propLogic21 _ _ fact254 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1075 : ¬(PrespectralSpace (sp0)) :=
  propLogic19 _ _ fact255 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1076 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic19 _ _ fact257 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1077 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic15 _ _ _ fact1074 fact1075 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp0)))
private theorem fact1078 : ¬(Finite (sp0)) :=
  propLogic19 _ _ fact259 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1079 : ¬(Countable (sp0)) :=
  propLogic19 _ _ fact260 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1080 : FirstCountableTopology (sp0) :=
  propLogic21 _ _ fact261 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1081 : ¬(SecondCountableTopology (sp0)) :=
  propLogic19 _ _ fact262 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1082 : BaireSpace (sp0) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1083 : T0Space (sp0) :=
  propLogic21 _ _ fact264 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1084 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic9 _ _ fact265 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1085 : ¬(T1Space (sp37)) :=
  have _h2359 : Nonempty (sp64) := condition362
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1086 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h2362 : Nonempty (sp64) := condition362
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1087 : ¬(T2Space (sp37)) :=
  have _h2365 : Nonempty (sp64) := condition362
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1088 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic9 _ _ fact269 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1089 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic9 _ _ fact270 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1090 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic9 _ _ fact271 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1091 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic8 _ _ fact272 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1092 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic90 _ _ _ fact273 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1093 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic9 _ _ fact274 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1094 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic9 _ _ fact275 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1095 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic11 _ _ fact276 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1096 : ¬(CompactSpace (sp37)) :=
  propLogic9 _ _ fact277 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1097 : LocallyCompactSpace (sp37) :=
  propLogic11 _ _ fact278 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1098 : ¬(PrespectralSpace (sp37)) :=
  propLogic9 _ _ fact279 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1099 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic11 _ _ fact280 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1100 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic9 _ _ fact281 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1101 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h2394 : Nonempty (sp64) := condition362
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1102 : ¬(Finite (sp37)) :=
  propLogic9 _ _ fact283 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1103 : ¬(Countable (sp37)) :=
  propLogic9 _ _ fact284 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1104 : FirstCountableTopology (sp37) :=
  propLogic11 _ _ fact285 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1105 : ¬(SecondCountableTopology (sp37)) :=
  propLogic9 _ _ fact286 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1106 : BaireSpace (sp37) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1107 : T0Space (sp37) :=
  propLogic11 _ _ fact288 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1108 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic9 _ _ fact289 («conditional_rule.closed-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1109 : Nonempty (sp44) := by
  have h2412 : Nonempty TopologyByExample.LongRay := condition240
  let : Nonempty TopologyByExample.LongRay := h2412
  have h2411 : Nonempty (sp44) := inferInstance
  exact h2411
private theorem fact1110 : ¬(T1Space (sp22)) :=
  have _h2413 : Nonempty (sp44) := condition1109
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1111 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2416 : Nonempty (sp44) := condition1109
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1112 : ¬(T2Space (sp22)) :=
  have _h2419 : Nonempty (sp44) := condition1109
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1113 : TopologyByExample.DSpace (sp22) :=
  propLogic11 _ _ fact293 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1114 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic9 _ _ fact294 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1115 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic9 _ _ fact295 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1116 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic8 _ _ fact296 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1117 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic90 _ _ _ fact297 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1118 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic9 _ _ fact298 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1119 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic9 _ _ fact299 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1120 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic11 _ _ fact300 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1121 : ¬(CompactSpace (sp22)) :=
  propLogic9 _ _ fact301 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1122 : LocallyCompactSpace (sp22) :=
  propLogic11 _ _ fact302 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1123 : ¬(PrespectralSpace (sp22)) :=
  propLogic9 _ _ fact303 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1124 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic11 _ _ fact304 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1125 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic9 _ _ fact305 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1126 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2448 : Nonempty (sp44) := condition1109
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1127 : ¬(Finite (sp22)) :=
  propLogic9 _ _ fact307 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1128 : ¬(Countable (sp22)) :=
  propLogic9 _ _ fact308 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1129 : FirstCountableTopology (sp22) :=
  propLogic11 _ _ fact309 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1130 : ¬(SecondCountableTopology (sp22)) :=
  propLogic9 _ _ fact310 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1131 : BaireSpace (sp22) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1132 : T0Space (sp22) :=
  propLogic11 _ _ fact312 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1133 : TopologyByExample.TDSpace (sp48) :=
  propLogic11 _ _ fact337 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1134 : ¬(T1Space (sp48)) :=
  have _h2465 : Nonempty (sp69) := condition387
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1135 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2468 : Nonempty (sp69) := condition387
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1136 : ¬(T2Space (sp48)) :=
  have _h2471 : Nonempty (sp69) := condition387
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1137 : TopologyByExample.DSpace (sp48) :=
  propLogic11 _ _ fact341 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1138 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic9 _ _ fact342 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1139 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic9 _ _ fact343 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1140 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic8 _ _ fact344 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1141 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic90 _ _ _ fact345 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1142 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic9 _ _ fact346 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1143 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic9 _ _ fact347 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1144 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic11 _ _ fact348 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1145 : ¬(CompactSpace (sp48)) :=
  propLogic9 _ _ fact349 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1146 : LocallyCompactSpace (sp48) :=
  propLogic11 _ _ fact350 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1147 : ¬(PrespectralSpace (sp48)) :=
  propLogic9 _ _ fact351 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1148 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic11 _ _ fact352 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1149 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic9 _ _ fact353 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1150 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2500 : Nonempty (sp69) := condition387
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1151 : ¬(Finite (sp48)) :=
  propLogic9 _ _ fact355 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1152 : ¬(Countable (sp48)) :=
  propLogic9 _ _ fact356 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1153 : FirstCountableTopology (sp48) :=
  propLogic11 _ _ fact357 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1154 : ¬(SecondCountableTopology (sp48)) :=
  propLogic9 _ _ fact358 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1155 : BaireSpace (sp48) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1156 : T0Space (sp48) :=
  propLogic11 _ _ fact360 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1157 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic40 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1158 : ¬(T1Space (sp61)) :=
  propLogic40 _ _ _ Shared03.fact414 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1159 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic40 _ _ _ Shared03.fact412 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1160 : ¬(T2Space (sp61)) :=
  propLogic40 _ _ _ Shared03.fact415 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1161 : TopologyByExample.DSpace (sp61) :=
  propLogic47 _ _ _ Shared03.fact358 Shared03.fact405 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1162 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic47 _ _ _ Shared03.fact366 Shared03.fact407 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1163 : TopologyByExample.SoberSpace (sp61) :=
  propLogic47 _ _ _ Shared03.fact364 Shared03.fact406 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1164 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic45 _ _ _ Shared03.fact336 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1165 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic45 _ _ _ Shared03.fact362 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1166 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic45 _ _ _ Shared03.fact343 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1167 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic45 _ _ _ Shared03.fact350 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1168 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic47 _ _ _ Shared03.fact354 Shared03.fact109 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1169 : ¬(CompactSpace (sp61)) :=
  propLogic45 _ _ _ Shared03.fact352 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1170 : LocallyCompactSpace (sp61) :=
  propLogic47 _ _ _ Shared03.fact353 Shared03.fact108 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1171 : ¬(PrespectralSpace (sp61)) :=
  propLogic45 _ _ _ Shared03.fact342 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1172 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic47 _ _ _ Shared03.fact351 Shared03.fact91 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1173 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic45 _ _ _ Shared03.fact361 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1174 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic45 _ _ _ Shared03.fact341 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1175 : ¬(Finite (sp61)) :=
  propLogic45 _ _ _ Shared03.fact359 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1176 : ¬(Countable (sp61)) :=
  propLogic45 _ _ _ Shared03.fact357 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1177 : FirstCountableTopology (sp61) :=
  propLogic47 _ _ _ Shared03.fact360 Shared03.fact411 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1178 : ¬(SecondCountableTopology (sp61)) :=
  propLogic45 _ _ _ Shared03.fact363 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1179 : BaireSpace (sp61) :=
  propLogic47 _ _ _ Shared03.fact348 Shared03.fact408 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1180 : T0Space (sp61) :=
  propLogic47 _ _ _ Shared03.fact365 Shared03.fact72 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1181 : TopologyByExample.TDSpace (sp66) :=
  propLogic21 _ _ Shared03.fact349 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1182 : ¬(T1Space (sp66)) :=
  have _h2565 : Nonempty TopologyByExample.LongRay := condition240
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1183 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h2568 : Nonempty TopologyByExample.LongRay := condition240
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1184 : ¬(T2Space (sp66)) :=
  have _h2571 : Nonempty TopologyByExample.LongRay := condition240
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1185 : TopologyByExample.DSpace (sp66) :=
  propLogic21 _ _ Shared03.fact358 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1186 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic21 _ _ Shared03.fact366 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1187 : TopologyByExample.SoberSpace (sp66) :=
  propLogic21 _ _ Shared03.fact364 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1188 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic18 _ _ Shared03.fact336 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1189 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic98 _ _ _ Shared03.fact362 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1190 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic19 _ _ Shared03.fact343 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1191 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic19 _ _ Shared03.fact350 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1192 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic21 _ _ Shared03.fact354 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1193 : ¬(CompactSpace (sp66)) :=
  propLogic19 _ _ Shared03.fact352 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1194 : LocallyCompactSpace (sp66) :=
  propLogic21 _ _ Shared03.fact353 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1195 : ¬(PrespectralSpace (sp66)) :=
  propLogic19 _ _ Shared03.fact342 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1196 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic21 _ _ Shared03.fact351 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1197 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic19 _ _ Shared03.fact361 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1198 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h2600 : Nonempty TopologyByExample.LongRay := condition240
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1199 : ¬(Finite (sp66)) :=
  propLogic19 _ _ Shared03.fact359 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1200 : ¬(Countable (sp66)) :=
  propLogic19 _ _ Shared03.fact357 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1201 : FirstCountableTopology (sp66) :=
  propLogic21 _ _ Shared03.fact360 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1202 : ¬(SecondCountableTopology (sp66)) :=
  propLogic19 _ _ Shared03.fact363 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1203 : BaireSpace (sp66) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1204 : T0Space (sp66) :=
  propLogic21 _ _ Shared03.fact365 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1205 : TopologyByExample.TDSpace (sp67) :=
  propLogic11 _ _ Shared03.fact349 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1206 : ¬(T1Space (sp67)) :=
  have _h2617 : Nonempty TopologyByExample.LongRay := condition240
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1207 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h2620 : Nonempty TopologyByExample.LongRay := condition240
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1208 : ¬(T2Space (sp67)) :=
  have _h2623 : Nonempty TopologyByExample.LongRay := condition240
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1209 : TopologyByExample.DSpace (sp67) :=
  propLogic11 _ _ Shared03.fact358 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1210 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic11 _ _ Shared03.fact366 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1211 : TopologyByExample.SoberSpace (sp67) :=
  propLogic11 _ _ Shared03.fact364 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1212 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic9 _ _ Shared03.fact336 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1213 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic9 _ _ Shared03.fact362 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1214 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic9 _ _ Shared03.fact343 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1215 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic9 _ _ Shared03.fact350 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1216 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic11 _ _ Shared03.fact354 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1217 : CompactSpace (sp67) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1218 : LocallyCompactSpace (sp67) :=
  propLogic11 _ _ Shared03.fact353 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1219 : ¬(PrespectralSpace (sp67)) :=
  propLogic9 _ _ Shared03.fact342 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1220 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic11 _ _ Shared03.fact351 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1221 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic9 _ _ Shared03.fact361 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1222 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h2652 : Nonempty TopologyByExample.LongRay := condition240
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1223 : ¬(Finite (sp67)) :=
  propLogic9 _ _ Shared03.fact359 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1224 : ¬(Countable (sp67)) :=
  propLogic9 _ _ Shared03.fact357 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1225 : FirstCountableTopology (sp67) :=
  propLogic11 _ _ Shared03.fact360 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1226 : ¬(SecondCountableTopology (sp67)) :=
  propLogic9 _ _ Shared03.fact363 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1227 : BaireSpace (sp67) :=
  propLogic11 _ _ Shared03.fact348 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1228 : T0Space (sp67) :=
  propLogic11 _ _ Shared03.fact365 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1229 : TopologyByExample.TDSpace (sp26) :=
  propLogic48 _ _ _ Shared01.fact933 Shared03.fact705 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1230 : ¬(T1Space (sp26)) :=
  propLogic49 _ _ _ Shared03.fact709 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1231 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact694 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1232 : ¬(T2Space (sp26)) :=
  propLogic49 _ _ _ Shared03.fact711 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1233 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact687 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1234 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact712 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1235 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact701 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1236 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic50 _ _ _ Shared01.fact889 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1237 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic50 _ _ _ Shared01.fact934 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1238 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic50 _ _ _ Shared01.fact896 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1239 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic50 _ _ _ Shared01.fact895 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1240 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic50 _ _ _ Shared01.fact910 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1241 : ¬(CompactSpace (sp26)) :=
  propLogic50 _ _ _ Shared01.fact930 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1242 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic50 _ _ _ Shared01.fact894 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1243 : ¬(PrespectralSpace (sp26)) :=
  propLogic50 _ _ _ Shared01.fact907 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1244 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact685 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1245 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic50 _ _ _ Shared01.fact931 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1246 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic50 _ _ _ Shared00.fact358 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1247 : ¬(Finite (sp26)) :=
  propLogic50 _ _ _ Shared01.fact920 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1248 : ¬(Countable (sp26)) :=
  propLogic50 _ _ _ Shared01.fact914 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1249 : FirstCountableTopology (sp26) :=
  propLogic48 _ _ _ Shared01.fact923 Shared03.fact692 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1250 : SecondCountableTopology (sp26) :=
  propLogic48 _ _ _ Shared01.fact922 Shared03.fact697 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1251 : BaireSpace (sp26) :=
  propLogic48 _ _ _ Shared01.fact898 Shared03.fact683 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1252 : T0Space (sp26) :=
  propLogic48 _ _ _ Shared01.fact945 Shared03.fact707 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1253 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic49 _ _ _ Shared03.fact828 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1254 : ¬(T1Space (sp34)) :=
  propLogic49 _ _ _ Shared03.fact831 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1255 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic49 _ _ _ Shared03.fact819 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1256 : ¬(T2Space (sp34)) :=
  propLogic49 _ _ _ Shared03.fact832 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1257 : TopologyByExample.DSpace (sp34) :=
  propLogic48 _ _ _ Shared00.fact348 Shared03.fact814 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1258 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic48 _ _ _ Shared00.fact357 Shared03.fact833 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1259 : TopologyByExample.SoberSpace (sp34) :=
  propLogic48 _ _ _ Shared01.fact909 Shared03.fact827 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1260 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic50 _ _ _ Shared01.fact889 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1261 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic50 _ _ _ Shared01.fact934 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1262 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic50 _ _ _ Shared01.fact896 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1263 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic50 _ _ _ Shared01.fact895 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1264 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic50 _ _ _ Shared01.fact910 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1265 : ¬(CompactSpace (sp34)) :=
  propLogic50 _ _ _ Shared01.fact930 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1266 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic50 _ _ _ Shared01.fact894 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1267 : ¬(PrespectralSpace (sp34)) :=
  propLogic50 _ _ _ Shared01.fact907 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1268 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic49 _ _ _ Shared03.fact801 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1269 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic50 _ _ _ Shared01.fact931 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1270 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic50 _ _ _ Shared00.fact358 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1271 : ¬(Finite (sp34)) :=
  propLogic50 _ _ _ Shared01.fact920 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1272 : ¬(Countable (sp34)) :=
  propLogic50 _ _ _ Shared01.fact914 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1273 : FirstCountableTopology (sp34) :=
  propLogic48 _ _ _ Shared01.fact923 Shared03.fact818 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1274 : SecondCountableTopology (sp34) :=
  propLogic48 _ _ _ Shared01.fact922 Shared03.fact825 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1275 : BaireSpace (sp34) :=
  propLogic48 _ _ _ Shared01.fact898 Shared03.fact794 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1276 : T0Space (sp34) :=
  propLogic48 _ _ _ Shared01.fact945 Shared03.fact830 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1277 : TopologyByExample.TDSpace (sp7) :=
  propLogic11 _ _ fact1229 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1278 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2767 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1279 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2768 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1278
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2768
  have h2769 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition511
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2769
  have h2766 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1280 : Nonempty (sp26) := by
  have h2770 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1279
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2770
  have h2765 : Nonempty (sp26) := inferInstance
  exact h2765
private theorem fact1281 : ¬(T1Space (sp7)) :=
  have _h2771 : Nonempty (sp26) := condition1280
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact1282 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2774 : Nonempty (sp26) := condition1280
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact1283 : ¬(T2Space (sp7)) :=
  have _h2777 : Nonempty (sp26) := condition1280
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact1284 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic9 _ _ fact1233 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact1285 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic9 _ _ fact1234 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact1286 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic9 _ _ fact1235 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact1287 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic9 _ _ fact1236 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact1288 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic9 _ _ fact1237 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact1289 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic9 _ _ fact1238 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact1290 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic9 _ _ fact1239 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact1291 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic9 _ _ fact1240 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact1292 : CompactSpace (sp7) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact1293 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic9 _ _ fact1242 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact1294 : ¬(PrespectralSpace (sp7)) :=
  propLogic9 _ _ fact1243 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact1295 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic9 _ _ fact1244 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact1296 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic9 _ _ fact1245 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact1297 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2806 : Nonempty (sp26) := condition1280
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact1298 : ¬(Finite (sp7)) :=
  propLogic9 _ _ fact1247 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact1299 : ¬(Countable (sp7)) :=
  propLogic9 _ _ fact1248 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact1300 : FirstCountableTopology (sp7) :=
  propLogic11 _ _ fact1249 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact1301 : SecondCountableTopology (sp7) :=
  propLogic11 _ _ fact1250 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact1302 : BaireSpace (sp7) :=
  propLogic11 _ _ fact1251 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact1303 : T0Space (sp7) :=
  propLogic11 _ _ fact1252 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact1304 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic9 _ _ fact1253 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1305 : Nonempty TopologyByExample.Telophase := by
  have h2825 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2825
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1306 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2826 : Nonempty TopologyByExample.Telophase := condition1305
  let : Nonempty TopologyByExample.Telophase := h2826
  have h2827 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  let : Nonempty TopologyByExample.NatTopScottSpace := h2827
  have h2824 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2824
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1307 : Nonempty (sp34) := by
  have h2828 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1306
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2828
  have h2823 : Nonempty (sp34) := inferInstance
  exact h2823
private theorem fact1308 : ¬(T1Space (sp15)) :=
  have _h2829 : Nonempty (sp34) := condition1307
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact1309 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h2832 : Nonempty (sp34) := condition1307
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact1310 : ¬(T2Space (sp15)) :=
  have _h2835 : Nonempty (sp34) := condition1307
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact1311 : TopologyByExample.DSpace (sp15) :=
  propLogic11 _ _ fact1257 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact1312 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic11 _ _ fact1258 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact1313 : TopologyByExample.SoberSpace (sp15) :=
  propLogic11 _ _ fact1259 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact1314 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic9 _ _ fact1260 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact1315 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic9 _ _ fact1261 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact1316 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic9 _ _ fact1262 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact1317 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic9 _ _ fact1263 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact1318 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic9 _ _ fact1264 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact1319 : CompactSpace (sp15) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact1320 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic9 _ _ fact1266 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact1321 : ¬(PrespectralSpace (sp15)) :=
  propLogic9 _ _ fact1267 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact1322 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic9 _ _ fact1268 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact1323 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic9 _ _ fact1269 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact1324 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h2864 : Nonempty (sp34) := condition1307
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1325 : ¬(Finite (sp15)) :=
  propLogic9 _ _ fact1271 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact1326 : ¬(Countable (sp15)) :=
  propLogic9 _ _ fact1272 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact1327 : FirstCountableTopology (sp15) :=
  propLogic11 _ _ fact1273 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact1328 : SecondCountableTopology (sp15) :=
  propLogic11 _ _ fact1274 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact1329 : BaireSpace (sp15) :=
  propLogic11 _ _ fact1275 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact1330 : T0Space (sp15) :=
  propLogic11 _ _ fact1276 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact1331 : TopologyByExample.TDSpace (sp28) :=
  propLogic11 _ _ Shared02.fact1233 («conditional_rule.closed-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1332 : Nonempty (sp53) := by
  have h2882 : Nonempty (sp71) := condition25
  let : Nonempty (sp71) := h2882
  have h2883 : Nonempty TopologyByExample.NatUpperSpace := condition26
  let : Nonempty TopologyByExample.NatUpperSpace := h2883
  have h2881 : Nonempty (sp53) := inferInstance
  exact h2881
private theorem fact1333 : ¬(T1Space (sp28)) :=
  have _h2884 : Nonempty (sp53) := condition1332
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1334 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2887 : Nonempty (sp53) := condition1332
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1335 : ¬(T2Space (sp28)) :=
  have _h2890 : Nonempty (sp53) := condition1332
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1336 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic9 _ _ Shared02.fact1228 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1337 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic9 _ _ fact31 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1338 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic9 _ _ fact33 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1339 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic8 _ _ fact411 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1340 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic90 _ _ _ fact412 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1341 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic9 _ _ fact413 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1342 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic9 _ _ fact414 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1343 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic11 _ _ Shared02.fact1225 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1344 : ¬(CompactSpace (sp28)) :=
  propLogic9 _ _ fact53 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1345 : LocallyCompactSpace (sp28) :=
  propLogic11 _ _ fact55 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1346 : ¬(PrespectralSpace (sp28)) :=
  propLogic9 _ _ fact415 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1347 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic9 _ _ fact58 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1348 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic9 _ _ fact416 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1349 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2919 : Nonempty (sp53) := condition1332
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1350 : ¬(Finite (sp28)) :=
  propLogic9 _ _ fact418 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1351 : ¬(Countable (sp28)) :=
  propLogic9 _ _ fact419 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1352 : FirstCountableTopology (sp28) :=
  propLogic11 _ _ fact421 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1353 : SecondCountableTopology (sp28) :=
  propLogic11 _ _ fact423 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1354 : BaireSpace (sp28) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1355 : T0Space (sp28) :=
  propLogic11 _ _ Shared02.fact1237 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1356 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic9 _ _ fact424 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1357 : Nonempty (sp32) := by
  have h2937 : Nonempty (sp71) := condition25
  let : Nonempty (sp71) := h2937
  have h2936 : Nonempty (sp32) := inferInstance
  exact h2936
private theorem fact1358 : ¬(T1Space (sp12)) :=
  have _h2938 : Nonempty (sp32) := condition1357
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1359 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2941 : Nonempty (sp32) := condition1357
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1360 : ¬(T2Space (sp12)) :=
  have _h2944 : Nonempty (sp32) := condition1357
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1361 : TopologyByExample.DSpace (sp12) :=
  propLogic11 _ _ fact428 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1362 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic9 _ _ fact429 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1363 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic9 _ _ fact430 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1364 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic8 _ _ fact431 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1365 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic90 _ _ _ fact432 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1366 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic9 _ _ fact433 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1367 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic9 _ _ fact434 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1368 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic11 _ _ fact435 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1369 : ¬(CompactSpace (sp12)) :=
  propLogic9 _ _ fact436 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1370 : LocallyCompactSpace (sp12) :=
  propLogic11 _ _ fact437 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1371 : ¬(PrespectralSpace (sp12)) :=
  propLogic9 _ _ fact438 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1372 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic9 _ _ fact439 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1373 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic9 _ _ fact440 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1374 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2973 : Nonempty (sp32) := condition1357
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1375 : ¬(Finite (sp12)) :=
  propLogic9 _ _ fact442 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1376 : ¬(Countable (sp12)) :=
  propLogic9 _ _ fact443 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1377 : FirstCountableTopology (sp12) :=
  propLogic11 _ _ fact444 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1378 : SecondCountableTopology (sp12) :=
  propLogic11 _ _ fact445 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1379 : BaireSpace (sp12) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1380 : T0Space (sp12) :=
  propLogic11 _ _ fact447 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1381 : ¬(TopologyByExample.TDSpace (sp51)) :=
  have _h2988 : Nonempty (sp71) := condition25
  have _h2989 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  propLogic40 _ _ _ Shared03.fact73 («conditional_rule.product-t-d» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1382 : ¬(T1Space (sp51)) :=
  have _h2992 : Nonempty (sp71) := condition25
  have _h2993 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  propLogic40 _ _ _ Shared03.fact414 («conditional_rule.product-t1» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1383 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h2996 : Nonempty (sp71) := condition25
  have _h2997 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  propLogic54 _ _ _ Shared02.fact438 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1384 : ¬(T2Space (sp51)) :=
  have _h3000 : Nonempty (sp71) := condition25
  have _h3001 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  propLogic45 _ _ _ Shared02.fact442 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1385 : TopologyByExample.DSpace (sp51) :=
  propLogic7 _ _ _ Shared03.fact1219 Shared03.fact405 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1386 : TopologyByExample.SoberSpace (sp51) :=
  propLogic7 _ _ _ Shared02.fact440 Shared03.fact406 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1387 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic2 _ _ fact1386 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact1388 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h3010 : Nonempty (sp71) := condition25
  have _h3011 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  propLogic45 _ _ _ Shared02.fact419 («conditional_rule.product-alexandrov» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1389 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h3014 : Nonempty (sp71) := condition25
  have _h3015 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  propLogic46 _ _ _ _ _ Shared02.fact439 («conditional_rule.product-scott-transfers» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1390 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h3018 : Nonempty (sp71) := condition25
  have _h3019 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  propLogic45 _ _ _ Shared02.fact418 («conditional_rule.product-b-space» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1391 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h3022 : Nonempty (sp71) := condition25
  have _h3023 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  propLogic45 _ _ _ Shared02.fact424 («conditional_rule.product-c-space» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1392 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic7 _ _ _ Shared03.fact1215 Shared03.fact109 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1393 : ¬(CompactSpace (sp51)) :=
  have _h3028 : Nonempty (sp71) := condition25
  have _h3029 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  propLogic45 _ _ _ Shared02.fact428 («conditional_rule.product-compact» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1394 : LocallyCompactSpace (sp51) :=
  propLogic7 _ _ _ Shared03.fact1214 Shared03.fact108 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1395 : ¬(PrespectralSpace (sp51)) :=
  have _h3034 : Nonempty (sp71) := condition25
  have _h3035 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  propLogic45 _ _ _ Shared02.fact417 («conditional_rule.product-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1396 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h3038 : Nonempty (sp71) := condition25
  have _h3039 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  propLogic56 _ _ _ _ _ Shared02.fact425 («conditional_rule.product-coherent-transfers» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1397 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h3042 : Nonempty (sp71) := condition25
  have _h3043 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  propLogic45 _ _ _ Shared02.fact436 («conditional_rule.product-noetherian» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1398 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h3046 : Nonempty (sp71) := condition25
  have _h3047 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  propLogic45 _ _ _ Shared02.fact443 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1399 : ¬(Finite (sp51)) :=
  have _h3050 : Nonempty (sp71) := condition25
  have _h3051 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  propLogic45 _ _ _ Shared02.fact437 («conditional_rule.product-finite» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1400 : ¬(Countable (sp51)) :=
  have _h3054 : Nonempty (sp71) := condition25
  have _h3055 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  propLogic45 _ _ _ Shared02.fact434 («conditional_rule.product-countable» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1401 : FirstCountableTopology (sp51) :=
  propLogic7 _ _ _ fact420 Shared03.fact411 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1402 : SecondCountableTopology (sp51) :=
  propLogic7 _ _ _ fact422 Shared03.fact410 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1403 : BaireSpace (sp51) :=
  have _h3062 : Nonempty (sp71) := condition25
  have _h3063 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  propLogic57 _ _ _ _ _ _ _ Shared02.fact421 Shared03.fact108 Shared03.fact407 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1404 : T0Space (sp51) :=
  propLogic7 _ _ _ Shared03.fact1224 Shared03.fact72 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1405 : TopologyByExample.TDSpace (sp56) :=
  propLogic21 _ _ Shared02.fact423 («conditional_rule.closed-extension-t-d» (X := (sp71)))
private theorem fact1406 : ¬(T1Space (sp56)) :=
  have _h3070 : Nonempty (sp71) := condition25
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp71)))
private theorem fact1407 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h3073 : Nonempty (sp71) := condition25
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp71)))
private theorem fact1408 : ¬(T2Space (sp56)) :=
  have _h3076 : Nonempty (sp71) := condition25
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp71)))
private theorem fact1409 : TopologyByExample.DSpace (sp56) :=
  propLogic21 _ _ Shared03.fact1219 («conditional_rule.closed-extension-d-space» (X := (sp71)))
private theorem fact1410 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic21 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp71)))
private theorem fact1411 : TopologyByExample.SoberSpace (sp56) :=
  propLogic21 _ _ Shared02.fact440 («conditional_rule.closed-extension-sober» (X := (sp71)))
private theorem fact1412 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic18 _ _ Shared02.fact419 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp71)))
private theorem fact1413 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic98 _ _ _ Shared02.fact439 («conditional_rule.closed-extension-scott» (X := (sp71)))
private theorem fact1414 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic19 _ _ Shared02.fact418 («conditional_rule.closed-extension-b-space» (X := (sp71)))
private theorem fact1415 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic19 _ _ Shared02.fact424 («conditional_rule.closed-extension-c-space» (X := (sp71)))
private theorem fact1416 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic21 _ _ Shared03.fact1215 («conditional_rule.closed-extension-core-compact» (X := (sp71)))
private theorem fact1417 : ¬(CompactSpace (sp56)) :=
  propLogic19 _ _ Shared02.fact428 («conditional_rule.closed-extension-compact» (X := (sp71)))
private theorem fact1418 : LocallyCompactSpace (sp56) :=
  propLogic21 _ _ Shared03.fact1214 («conditional_rule.closed-extension-locally-compact» (X := (sp71)))
private theorem fact1419 : ¬(PrespectralSpace (sp56)) :=
  propLogic19 _ _ Shared02.fact417 («conditional_rule.closed-extension-compact-open-basis» (X := (sp71)))
private theorem fact1420 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic19 _ _ Shared02.fact425 («conditional_rule.closed-extension-coherent» (X := (sp71)))
private theorem fact1421 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic19 _ _ Shared02.fact436 («conditional_rule.closed-extension-noetherian» (X := (sp71)))
private theorem fact1422 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h3105 : Nonempty (sp71) := condition25
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact1423 : ¬(Finite (sp56)) :=
  propLogic19 _ _ Shared02.fact437 («conditional_rule.closed-extension-finite» (X := (sp71)))
private theorem fact1424 : ¬(Countable (sp56)) :=
  propLogic19 _ _ Shared02.fact434 («conditional_rule.closed-extension-countable» (X := (sp71)))
private theorem fact1425 : FirstCountableTopology (sp56) :=
  propLogic21 _ _ fact420 («conditional_rule.closed-extension-first-countable» (X := (sp71)))
private theorem fact1426 : SecondCountableTopology (sp56) :=
  propLogic21 _ _ fact422 («conditional_rule.closed-extension-second-countable» (X := (sp71)))
private theorem fact1427 : BaireSpace (sp56) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp71)))
private theorem fact1428 : T0Space (sp56) :=
  propLogic21 _ _ Shared03.fact1224 («conditional_rule.closed-extension-t0» (X := (sp71)))
private theorem fact1429 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic9 _ _ fact496 («conditional_rule.closed-extension-t-d» (X := (sp11)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1430 : Nonempty (CofiniteTopology ℕ) := by
  have h3125 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3125
  have h3124 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3125
    exact (inferInstance))
  exact h3124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1431 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3126 : Nonempty (CofiniteTopology ℕ) := condition1430
  let : Nonempty (CofiniteTopology ℕ) := h3126
  have h3127 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  let : Nonempty TopologyByExample.NatTopScottSpace := h3127
  have h3123 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1432 : Nonempty (sp11) := by
  have h3128 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1431
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3128
  have h3122 : Nonempty (sp11) := inferInstance
  exact h3122
private theorem fact1433 : ¬(T1Space (sp1)) :=
  have _h3129 : Nonempty (sp11) := condition1432
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp11)))
private theorem fact1434 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3132 : Nonempty (sp11) := condition1432
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp11)))
private theorem fact1435 : ¬(T2Space (sp1)) :=
  have _h3135 : Nonempty (sp11) := condition1432
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp11)))
private theorem fact1436 : TopologyByExample.DSpace (sp1) :=
  propLogic11 _ _ fact501 («conditional_rule.closed-extension-d-space» (X := (sp11)))
private theorem fact1437 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic9 _ _ fact502 («conditional_rule.closed-extension-well-filtered» (X := (sp11)))
private theorem fact1438 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic9 _ _ fact503 («conditional_rule.closed-extension-sober» (X := (sp11)))
private theorem fact1439 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic8 _ _ fact504 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp11)))
private theorem fact1440 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic90 _ _ _ fact505 («conditional_rule.closed-extension-scott» (X := (sp11)))
private theorem fact1441 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic9 _ _ fact506 («conditional_rule.closed-extension-b-space» (X := (sp11)))
private theorem fact1442 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic9 _ _ fact507 («conditional_rule.closed-extension-c-space» (X := (sp11)))
private theorem fact1443 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic11 _ _ fact509 («conditional_rule.closed-extension-core-compact» (X := (sp11)))
private theorem fact1444 : ¬(CompactSpace (sp1)) :=
  propLogic9 _ _ fact513 («conditional_rule.closed-extension-compact» (X := (sp11)))
private theorem fact1445 : LocallyCompactSpace (sp1) :=
  propLogic11 _ _ fact515 («conditional_rule.closed-extension-locally-compact» (X := (sp11)))
private theorem fact1446 : PrespectralSpace (sp1) :=
  propLogic11 _ _ fact517 («conditional_rule.closed-extension-compact-open-basis» (X := (sp11)))
private theorem fact1447 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic9 _ _ fact519 («conditional_rule.closed-extension-coherent» (X := (sp11)))
private theorem fact1448 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic9 _ _ fact521 («conditional_rule.closed-extension-noetherian» (X := (sp11)))
private theorem fact1449 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3164 : Nonempty (sp11) := condition1432
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp11)))
private theorem fact1450 : ¬(Finite (sp1)) :=
  propLogic9 _ _ fact523 («conditional_rule.closed-extension-finite» (X := (sp11)))
private theorem fact1451 : ¬(Countable (sp1)) :=
  propLogic9 _ _ fact525 («conditional_rule.closed-extension-countable» (X := (sp11)))
private theorem fact1452 : FirstCountableTopology (sp1) :=
  propLogic11 _ _ fact527 («conditional_rule.closed-extension-first-countable» (X := (sp11)))
private theorem fact1453 : SecondCountableTopology (sp1) :=
  propLogic11 _ _ fact529 («conditional_rule.closed-extension-second-countable» (X := (sp11)))
private theorem fact1454 : BaireSpace (sp1) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp11)))
private theorem fact1455 : T0Space (sp1) :=
  propLogic11 _ _ fact532 («conditional_rule.closed-extension-t0» (X := (sp11)))
private theorem fact1456 : TopologyByExample.TDSpace (sp14) :=
  propLogic11 _ _ fact533 («conditional_rule.closed-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1457 : Nonempty (sp35) := by
  have h3182 : Nonempty TopologyByExample.KhalimskyLine := condition510
  let : Nonempty TopologyByExample.KhalimskyLine := h3182
  have h3181 : Nonempty (sp35) := inferInstance
  exact h3181
private theorem fact1458 : ¬(T1Space (sp14)) :=
  have _h3183 : Nonempty (sp35) := condition1457
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1459 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h3186 : Nonempty (sp35) := condition1457
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1460 : ¬(T2Space (sp14)) :=
  have _h3189 : Nonempty (sp35) := condition1457
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1461 : TopologyByExample.DSpace (sp14) :=
  propLogic11 _ _ fact537 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1462 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic9 _ _ fact538 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1463 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic9 _ _ fact539 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1464 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic8 _ _ fact540 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1465 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic90 _ _ _ fact541 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1466 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic9 _ _ fact542 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1467 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic9 _ _ fact543 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1468 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic11 _ _ fact544 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1469 : ¬(CompactSpace (sp14)) :=
  propLogic9 _ _ fact545 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1470 : LocallyCompactSpace (sp14) :=
  propLogic11 _ _ fact546 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1471 : PrespectralSpace (sp14) :=
  propLogic11 _ _ fact547 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1472 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic9 _ _ fact548 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1473 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic9 _ _ fact549 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1474 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h3218 : Nonempty (sp35) := condition1457
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1475 : ¬(Finite (sp14)) :=
  propLogic9 _ _ fact551 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1476 : ¬(Countable (sp14)) :=
  propLogic9 _ _ fact552 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1477 : FirstCountableTopology (sp14) :=
  propLogic11 _ _ fact553 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1478 : SecondCountableTopology (sp14) :=
  propLogic11 _ _ fact554 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1479 : BaireSpace (sp14) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1480 : T0Space (sp14) :=
  propLogic11 _ _ fact556 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1481 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic52 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1482 : ¬(T1Space (sp25)) :=
  propLogic52 _ _ _ Shared03.fact414 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1483 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic52 _ _ _ Shared03.fact412 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1484 : ¬(T2Space (sp25)) :=
  propLogic52 _ _ _ Shared03.fact415 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1485 : TopologyByExample.DSpace (sp25) :=
  propLogic53 _ _ _ Shared03.fact405 fact500 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1486 : TopologyByExample.SoberSpace (sp52) :=
  propLogic63 _ _ _ Shared02.fact410 Shared03.fact679 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1487 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic2 _ _ fact1486 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp52)))
private theorem fact1488 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic53 _ _ _ Shared03.fact407 fact1487 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1489 : TopologyByExample.SoberSpace (sp25) :=
  propLogic53 _ _ _ Shared03.fact406 fact1486 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1490 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic52 _ _ _ Shared03.fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1491 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h3254 : Nonempty TopologyByExample.KhalimskyLine := condition510
  have _h3255 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition511
  propLogic66 _ _ _ _ _ Shared02.fact628 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1492 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic51 _ _ _ fact1491 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1493 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h3260 : Nonempty TopologyByExample.KhalimskyLine := condition510
  have _h3261 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition511
  propLogic49 _ _ _ Shared02.fact600 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1494 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic51 _ _ _ fact1493 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1495 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h3266 : Nonempty TopologyByExample.KhalimskyLine := condition510
  have _h3267 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition511
  propLogic49 _ _ _ Shared02.fact599 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1496 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic51 _ _ _ fact1495 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1497 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic53 _ _ _ Shared03.fact109 fact508 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1498 : ¬(CompactSpace (sp25)) :=
  propLogic51 _ _ _ fact512 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1499 : LocallyCompactSpace (sp25) :=
  propLogic53 _ _ _ Shared03.fact108 fact514 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1500 : PrespectralSpace (sp25) :=
  propLogic53 _ _ _ Shared03.fact409 fact516 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1501 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic51 _ _ _ fact518 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1502 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic51 _ _ _ fact520 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1503 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic52 _ _ _ Shared03.fact417 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1504 : ¬(Finite (sp25)) :=
  propLogic52 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1505 : ¬(Countable (sp25)) :=
  propLogic51 _ _ _ fact524 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1506 : FirstCountableTopology (sp25) :=
  propLogic53 _ _ _ Shared03.fact411 fact526 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1507 : SecondCountableTopology (sp25) :=
  propLogic53 _ _ _ Shared03.fact410 fact528 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1508 : BaireSpace (sp52) :=
  have _h3294 : Nonempty TopologyByExample.KhalimskyLine := condition510
  have _h3295 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition511
  propLogic84 _ _ _ _ _ _ _ Shared03.fact1053 Shared03.fact678 Shared03.fact680 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1509 : BaireSpace (sp25) :=
  propLogic53 _ _ _ Shared03.fact408 fact1508 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1510 : T0Space (sp25) :=
  propLogic53 _ _ _ Shared03.fact72 fact531 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1511 : TopologyByExample.TDSpace (sp52) :=
  propLogic63 _ _ _ Shared02.fact412 Shared03.fact704 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1512 : ¬(T1Space (sp52)) :=
  have _h3303 : Nonempty TopologyByExample.KhalimskyLine := condition510
  have _h3304 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition511
  propLogic50 _ _ _ Shared03.fact1084 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1513 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h3307 : Nonempty TopologyByExample.KhalimskyLine := condition510
  have _h3308 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition511
  propLogic64 _ _ _ Shared03.fact693 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1514 : ¬(T2Space (sp52)) :=
  have _h3311 : Nonempty TopologyByExample.KhalimskyLine := condition510
  have _h3312 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition511
  propLogic49 _ _ _ Shared03.fact710 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1515 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h3315 : Nonempty TopologyByExample.KhalimskyLine := condition510
  have _h3316 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition511
  propLogic49 _ _ _ Shared02.fact596 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1516 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h3319 : Nonempty TopologyByExample.KhalimskyLine := condition510
  have _h3320 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition511
  propLogic49 _ _ _ Shared02.fact594 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1517 : ¬(Finite (sp52)) :=
  have _h3323 : Nonempty TopologyByExample.KhalimskyLine := condition510
  have _h3324 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition511
  propLogic49 _ _ _ Shared02.fact745 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1518 : ¬(T1Space (sp59)) :=
  propLogic40 _ _ _ Shared03.fact708 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1519 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic40 _ _ _ Shared03.fact983 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1520 : ¬(T2Space (sp59)) :=
  propLogic40 _ _ _ Shared03.fact1006 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1521 : ¬(CompactSpace (sp59)) :=
  propLogic45 _ _ _ Shared01.fact930 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1522 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic45 _ _ _ Shared00.fact358 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1523 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic9 _ _ fact624 («conditional_rule.closed-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1524 : Nonempty (sp16) := by
  have h3340 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  let : Nonempty TopologyByExample.NatTopScottSpace := h3340
  have h3339 : Nonempty (sp16) := inferInstance
  exact h3339
private theorem fact1525 : ¬(T1Space (sp2)) :=
  have _h3341 : Nonempty (sp16) := condition1524
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp16)))
private theorem fact1526 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h3344 : Nonempty (sp16) := condition1524
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp16)))
private theorem fact1527 : ¬(T2Space (sp2)) :=
  have _h3347 : Nonempty (sp16) := condition1524
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp16)))
private theorem fact1528 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic9 _ _ fact629 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1529 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic9 _ _ fact631 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1530 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic9 _ _ fact633 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1531 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic8 _ _ fact634 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1532 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic90 _ _ _ fact636 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1533 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic9 _ _ fact638 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1534 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic9 _ _ fact640 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1535 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic11 _ _ fact642 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1536 : ¬(CompactSpace (sp2)) :=
  propLogic9 _ _ fact644 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1537 : LocallyCompactSpace (sp2) :=
  propLogic11 _ _ fact646 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1538 : PrespectralSpace (sp2) :=
  propLogic11 _ _ fact648 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1539 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic11 _ _ fact650 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1540 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic9 _ _ fact652 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1541 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h3376 : Nonempty (sp16) := condition1524
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact1542 : ¬(Finite (sp2)) :=
  propLogic9 _ _ fact654 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1543 : Countable (sp2) :=
  propLogic11 _ _ fact656 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1544 : FirstCountableTopology (sp2) :=
  propLogic11 _ _ fact658 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1545 : SecondCountableTopology (sp2) :=
  propLogic11 _ _ fact660 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1546 : BaireSpace (sp2) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1547 : T0Space (sp2) :=
  propLogic11 _ _ fact664 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1548 : TopologyByExample.TDSpace (sp20) :=
  propLogic11 _ _ fact665 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1549 : Nonempty (sp42) := by
  have h3394 : Nonempty TopologyByExample.KhalimskyLine := condition510
  let : Nonempty TopologyByExample.KhalimskyLine := h3394
  have h3393 : Nonempty (sp42) := inferInstance
  exact h3393
private theorem fact1550 : ¬(T1Space (sp20)) :=
  have _h3395 : Nonempty (sp42) := condition1549
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1551 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h3398 : Nonempty (sp42) := condition1549
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1552 : ¬(T2Space (sp20)) :=
  have _h3401 : Nonempty (sp42) := condition1549
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1553 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic9 _ _ fact628 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1554 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic9 _ _ fact630 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1555 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic9 _ _ fact632 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1556 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic8 _ _ fact669 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1557 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic90 _ _ _ fact635 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1558 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic9 _ _ fact637 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1559 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic9 _ _ fact639 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1560 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic11 _ _ fact641 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1561 : ¬(CompactSpace (sp20)) :=
  propLogic9 _ _ fact643 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1562 : LocallyCompactSpace (sp20) :=
  propLogic11 _ _ fact645 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1563 : PrespectralSpace (sp20) :=
  propLogic11 _ _ fact647 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1564 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic11 _ _ fact649 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1565 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic9 _ _ fact651 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1566 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3430 : Nonempty (sp42) := condition1549
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1567 : ¬(Finite (sp20)) :=
  propLogic9 _ _ fact671 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1568 : Countable (sp20) :=
  propLogic11 _ _ fact655 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1569 : FirstCountableTopology (sp20) :=
  propLogic11 _ _ fact657 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1570 : SecondCountableTopology (sp20) :=
  propLogic11 _ _ fact659 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1571 : BaireSpace (sp20) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1572 : T0Space (sp20) :=
  propLogic11 _ _ fact663 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1573 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic9 _ _ fact672 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact1574 : ¬(T1Space (sp17)) :=
  have _h3447 : Nonempty (sp40) := condition751
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1575 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h3450 : Nonempty (sp40) := condition751
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1576 : ¬(T2Space (sp17)) :=
  have _h3453 : Nonempty (sp40) := condition751
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1577 : TopologyByExample.DSpace (sp17) :=
  propLogic11 _ _ fact676 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1578 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic9 _ _ fact677 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1579 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic9 _ _ fact678 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1580 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic8 _ _ fact679 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1581 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic90 _ _ _ fact680 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1582 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic9 _ _ fact681 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1583 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic9 _ _ fact682 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1584 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic11 _ _ fact683 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1585 : ¬(CompactSpace (sp17)) :=
  propLogic9 _ _ fact684 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1586 : LocallyCompactSpace (sp17) :=
  propLogic11 _ _ fact685 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1587 : PrespectralSpace (sp17) :=
  propLogic11 _ _ fact686 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1588 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic11 _ _ fact687 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1589 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic9 _ _ fact688 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1590 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h3482 : Nonempty (sp40) := condition751
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1591 : ¬(Finite (sp17)) :=
  propLogic9 _ _ fact690 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1592 : Countable (sp17) :=
  propLogic11 _ _ fact691 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1593 : FirstCountableTopology (sp17) :=
  propLogic11 _ _ fact692 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1594 : SecondCountableTopology (sp17) :=
  propLogic11 _ _ fact693 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1595 : BaireSpace (sp17) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1596 : T0Space (sp17) :=
  propLogic11 _ _ fact695 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1597 : TopologyByExample.TDSpace (sp43) :=
  propLogic11 _ _ fact696 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1598 : ¬(T1Space (sp43)) :=
  have _h3499 : Nonempty (sp68) := condition776
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1599 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h3502 : Nonempty (sp68) := condition776
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1600 : ¬(T2Space (sp43)) :=
  have _h3505 : Nonempty (sp68) := condition776
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1601 : TopologyByExample.DSpace (sp43) :=
  propLogic11 _ _ fact700 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1602 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic9 _ _ fact701 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1603 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic9 _ _ fact702 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1604 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic8 _ _ fact703 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1605 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic90 _ _ _ fact704 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1606 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic9 _ _ fact705 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1607 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic9 _ _ fact706 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1608 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic11 _ _ fact707 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1609 : ¬(CompactSpace (sp43)) :=
  propLogic9 _ _ fact708 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1610 : LocallyCompactSpace (sp43) :=
  propLogic11 _ _ fact709 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1611 : PrespectralSpace (sp43) :=
  propLogic11 _ _ fact710 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1612 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic11 _ _ fact711 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1613 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic9 _ _ fact712 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1614 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h3534 : Nonempty (sp68) := condition776
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1615 : ¬(Finite (sp43)) :=
  propLogic9 _ _ fact714 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1616 : Countable (sp43) :=
  propLogic11 _ _ fact715 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1617 : FirstCountableTopology (sp43) :=
  propLogic11 _ _ fact716 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1618 : SecondCountableTopology (sp43) :=
  propLogic11 _ _ fact717 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1619 : BaireSpace (sp43) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1620 : T0Space (sp43) :=
  propLogic11 _ _ fact719 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1621 : TopologyByExample.DSpace (sp57) :=
  propLogic48 _ _ _ Shared03.fact405 Shared03.fact1074 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1622 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic48 _ _ _ Shared03.fact407 Shared02.fact416 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1623 : TopologyByExample.SoberSpace (sp57) :=
  propLogic48 _ _ _ Shared03.fact406 Shared02.fact410 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1624 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic48 _ _ _ Shared03.fact413 Shared03.fact1075 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1625 : BaireSpace (sp57) :=
  propLogic48 _ _ _ Shared03.fact408 Shared03.fact1053 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1626 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic19 _ _ fact750 («conditional_rule.closed-extension-t-d» (X := (sp19)))
private theorem fact1627 : ¬(T1Space (sp3)) :=
  propLogic3 _ _ fact1626 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1628 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic19 _ _ fact756 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact1629 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic0 _ _ fact1628 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1630 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic10 _ («conditional_rule.closed-extension-path-connected» (X := (sp19)))
private theorem fact1631 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp19)) :=
  have _h3571 : Nonempty (sp40) := condition751
  propLogic13 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp40)))
private theorem fact1632 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic18 _ _ fact1631 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp19)))
private theorem fact1633 : ¬(T2Space (sp3)) :=
  propLogic15 _ _ _ fact1630 fact1632 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1634 : TopologyByExample.DSpace (sp3) :=
  propLogic21 _ _ fact755 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact1635 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic19 _ _ fact757 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact1636 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic18 _ _ fact758 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact1637 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic98 _ _ _ fact759 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact1638 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic19 _ _ fact760 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact1639 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic19 _ _ fact761 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact1640 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic21 _ _ fact762 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact1641 : CompactSpace (sp3) :=
  propLogic21 _ _ fact763 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact1642 : LocallyCompactSpace (sp3) :=
  propLogic21 _ _ fact764 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact1643 : PrespectralSpace (sp3) :=
  propLogic21 _ _ fact765 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact1644 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic21 _ _ fact766 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact1645 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic19 _ _ fact767 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact1646 : PreconnectedSpace (sp3) :=
  propLogic1 _ _ fact1630 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact1647 : ¬(IndiscreteTopology (sp3)) :=
  propLogic0 _ _ fact1645 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact1648 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic34 _ _ _ fact1646 fact1647 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact1649 : ¬(Finite (sp3)) :=
  propLogic19 _ _ fact769 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact1650 : Countable (sp3) :=
  propLogic21 _ _ fact770 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact1651 : FirstCountableTopology (sp3) :=
  propLogic21 _ _ fact771 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact1652 : SecondCountableTopology (sp3) :=
  propLogic21 _ _ fact772 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact1653 : BaireSpace (sp3) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact1654 : T0Space (sp3) :=
  propLogic21 _ _ fact774 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact1655 : TopologyByExample.TDSpace (sp23) :=
  propLogic21 _ _ fact775 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1656 : TopologyByExample.PathPreconnectedSpace (sp23) :=
  propLogic10 _ («conditional_rule.closed-extension-path-connected» (X := (sp46)))
private theorem fact1657 : PreconnectedSpace (sp23) :=
  propLogic1 _ _ fact1656 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp23)))
private theorem fact1658 : TopologyByExample.HasIsolatedPoint (sp23) :=
  propLogic10 _ («conditional_rule.closed-extension-isolated-point» (X := (sp46)))
private theorem fact1659 : PreconnectedSpace (sp46) :=
  propLogic10 _ («conditional_rule.open-extension-connected» (X := (sp68)))
private theorem fact1660 : ¬(TotallyDisconnectedSpace (sp68)) :=
  propLogic49 _ _ _ Shared02.fact358 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1661 : ¬(TopologyByExample.HasDispersionPoint (sp46)) :=
  propLogic114 _ _ fact1660 («conditional_rule.open-extension-dispersion-point» (X := (sp68)))
private theorem fact1662 : ¬(CompletelyNormalSpace (sp68)) :=
  propLogic49 _ _ _ Shared02.fact343 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1663 : ¬(CompletelyNormalSpace (sp46)) :=
  propLogic9 _ _ fact1662 («conditional_rule.open-extension-completely-normal» (X := (sp68)))
private theorem fact1664 : ¬(TopologyByExample.BiconnectedSpace (sp46)) :=
  propLogic116 _ _ _ _ fact777 fact1661 fact1663 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp46)) (h1 := h1) (h3 := h3))
private theorem fact1665 : ¬(TopologyByExample.BiconnectedSpace (sp23)) :=
  propLogic117 _ _ _ fact1659 fact1664 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp46)))
private theorem fact1666 : ¬(Subsingleton (sp23)) :=
  propLogic3 _ _ fact1665 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp23)))
private theorem fact1667 : ¬(T1Space (sp23)) :=
  propLogic4 _ _ _ _ fact1657 fact1658 fact1666 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp23)))
private theorem fact1668 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic19 _ _ fact781 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1669 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic0 _ _ fact1668 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp23)))
private theorem fact1670 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp46)) :=
  have _h3650 : Nonempty (sp68) := condition776
  propLogic13 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1671 : ¬(TopologyByExample.ArcConnectedSpace (sp23)) :=
  propLogic18 _ _ fact1670 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp46)))
private theorem fact1672 : ¬(T2Space (sp23)) :=
  propLogic15 _ _ _ fact1656 fact1671 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp23)))
private theorem fact1673 : TopologyByExample.DSpace (sp23) :=
  propLogic21 _ _ fact780 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1674 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic19 _ _ fact782 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1675 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic18 _ _ fact783 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1676 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic98 _ _ _ fact784 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1677 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic19 _ _ fact785 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1678 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic19 _ _ fact786 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1679 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic21 _ _ fact787 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1680 : CompactSpace (sp23) :=
  propLogic21 _ _ fact788 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1681 : LocallyCompactSpace (sp23) :=
  propLogic21 _ _ fact789 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1682 : PrespectralSpace (sp23) :=
  propLogic21 _ _ fact790 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1683 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic21 _ _ fact791 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1684 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic19 _ _ fact792 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1685 : ¬(IndiscreteTopology (sp23)) :=
  propLogic0 _ _ fact1684 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp23)))
private theorem fact1686 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic34 _ _ _ fact1657 fact1685 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp23)))
private theorem fact1687 : ¬(Finite (sp23)) :=
  propLogic19 _ _ fact794 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1688 : Countable (sp23) :=
  propLogic21 _ _ fact795 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1689 : FirstCountableTopology (sp23) :=
  propLogic21 _ _ fact796 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1690 : SecondCountableTopology (sp23) :=
  propLogic21 _ _ fact797 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1691 : BaireSpace (sp23) :=
  propLogic10 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1692 : T0Space (sp23) :=
  propLogic21 _ _ fact799 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1693 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic9 _ _ Shared00.fact963 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1694 : Nonempty (sp57) := by
  have h3698 : Nonempty TopologyByExample.NatTopScottSpace := condition801
  let : Nonempty TopologyByExample.NatTopScottSpace := h3698
  have h3697 : Nonempty (sp57) := inferInstance
  exact h3697
private theorem fact1695 : ¬(T1Space (sp31)) :=
  have _h3699 : Nonempty (sp57) := condition1694
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1696 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h3702 : Nonempty (sp57) := condition1694
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1697 : ¬(T2Space (sp31)) :=
  have _h3705 : Nonempty (sp57) := condition1694
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1698 : TopologyByExample.DSpace (sp31) :=
  propLogic11 _ _ fact1621 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1699 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic11 _ _ fact1622 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1700 : TopologyByExample.SoberSpace (sp31) :=
  propLogic11 _ _ fact1623 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1701 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic9 _ _ Shared00.fact938 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1702 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic11 _ _ fact1624 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1703 : TopologyByExample.BSpace (sp31) :=
  propLogic11 _ _ Shared00.fact940 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1704 : TopologyByExample.CSpace (sp31) :=
  propLogic11 _ _ Shared00.fact942 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1705 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic11 _ _ Shared00.fact952 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1706 : CompactSpace (sp31) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1707 : LocallyCompactSpace (sp31) :=
  propLogic11 _ _ Shared00.fact960 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1708 : PrespectralSpace (sp31) :=
  propLogic11 _ _ Shared00.fact949 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1709 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic11 _ _ Shared00.fact946 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1710 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic9 _ _ Shared00.fact961 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1711 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h3734 : Nonempty (sp57) := condition1694
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1712 : ¬(Finite (sp31)) :=
  propLogic9 _ _ Shared00.fact955 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1713 : Countable (sp31) :=
  propLogic11 _ _ Shared00.fact954 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1714 : FirstCountableTopology (sp31) :=
  propLogic11 _ _ Shared00.fact958 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1715 : SecondCountableTopology (sp31) :=
  propLogic11 _ _ Shared00.fact962 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1716 : BaireSpace (sp31) :=
  propLogic11 _ _ fact1625 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1717 : T0Space (sp31) :=
  propLogic11 _ _ Shared00.fact964 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1718 : TopologyByExample.TDSpace (sp63) :=
  propLogic11 _ _ Shared02.fact412 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1719 : ¬(T1Space (sp63)) :=
  have _h3751 : Nonempty TopologyByExample.KhalimskyLine := condition510
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1720 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h3754 : Nonempty TopologyByExample.KhalimskyLine := condition510
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1721 : ¬(T2Space (sp63)) :=
  have _h3757 : Nonempty TopologyByExample.KhalimskyLine := condition510
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1722 : TopologyByExample.DSpace (sp63) :=
  propLogic11 _ _ Shared03.fact1074 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1723 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic11 _ _ Shared02.fact416 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1724 : TopologyByExample.SoberSpace (sp63) :=
  propLogic11 _ _ Shared02.fact410 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1725 : AlexandrovDiscrete (sp63) :=
  propLogic11 _ _ Shared03.fact110 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1726 : TopologyByExample.ScottTopologySpace (sp63) :=
  propLogic11 _ _ Shared03.fact1075 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1727 : TopologyByExample.BSpace (sp63) :=
  propLogic11 _ _ Shared03.fact1057 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1728 : TopologyByExample.CSpace (sp63) :=
  propLogic11 _ _ Shared03.fact1073 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1729 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic11 _ _ Shared03.fact112 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1730 : CompactSpace (sp63) :=
  propLogic10 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1731 : LocallyCompactSpace (sp63) :=
  propLogic11 _ _ Shared03.fact111 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1732 : PrespectralSpace (sp63) :=
  propLogic11 _ _ Shared03.fact1058 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1733 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic11 _ _ Shared03.fact92 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1734 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic9 _ _ Shared03.fact151 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1735 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h3786 : Nonempty TopologyByExample.KhalimskyLine := condition510
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1736 : ¬(Finite (sp63)) :=
  propLogic9 _ _ Shared03.fact1061 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1737 : Countable (sp63) :=
  propLogic11 _ _ Shared03.fact124 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1738 : FirstCountableTopology (sp63) :=
  propLogic11 _ _ Shared03.fact1063 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1739 : SecondCountableTopology (sp63) :=
  propLogic11 _ _ Shared03.fact1077 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1740 : BaireSpace (sp63) :=
  propLogic11 _ _ Shared03.fact1053 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1741 : T0Space (sp63) :=
  propLogic11 _ _ Shared03.fact174 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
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
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared02.fact1234, Shared02.fact1240, fact28, fact30, Shared02.fact1229, fact32, fact34, fact37, fact39, fact50, fact52, Shared02.fact1226, fact54, fact56, fact57, fact59, fact64, fact65, fact68, fact73, fact78, fact81, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true Shared02.fact1234) (dec_false Shared02.fact1240) (dec_false fact28) (dec_false fact30) (dec_false Shared02.fact1229) (dec_false fact32) (dec_false fact34) (dec_false fact37) (dec_false fact39) (dec_false fact50) (dec_false fact52) (dec_true Shared02.fact1226) (dec_false fact54) (dec_true fact56) (dec_false fact57) (dec_false fact59) (dec_false fact64) (dec_false fact65) (dec_false fact68) (dec_false fact73) (dec_false fact78) (dec_false fact81) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared02.fact1238, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared03.fact1223, Shared03.fact1227, fact86, fact88, Shared03.fact1222, fact90, fact92, fact94, fact96, fact98, fact100, Shared03.fact1217, fact102, fact104, fact106, fact108, fact110, fact112, fact114, fact116, fact118, fact120, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false Shared03.fact1223) (dec_false Shared03.fact1227) (dec_false fact86) (dec_false fact88) (dec_true Shared03.fact1222) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_true Shared03.fact1217) (dec_false fact102) (dec_true fact104) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_false fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared03.fact1226, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact123, fact124, fact85, fact87, Shared03.fact1221, fact89, fact91, fact93, fact95, fact97, fact99, Shared03.fact1216, fact101, fact103, fact105, fact107, fact109, fact111, fact113, fact115, fact117, fact119, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact123) (dec_true fact124) (dec_false fact85) (dec_false fact87) (dec_true Shared03.fact1221) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_true Shared03.fact1216) (dec_false fact101) (dec_true fact103) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact1225, realises31⟩
-- 11111110000000010001000: sum(arens-space, kirch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) := ⟨fact128, fact129, fact131, fact132, fact134, fact136, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact148, fact149, fact154, fact155, fact157, fact158, fact159, fact164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)) = (fun i ↦ (557183 : Nat).testBit i.val) :=
  Core.mk_realises 557183 (dec_true fact128) (dec_true fact129) (dec_true fact131) (dec_true fact132) (dec_true fact134) (dec_true fact136) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_true fact148) (dec_false fact149) (dec_false fact154) (dec_false fact155) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_false fact164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557183 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)), inferInstance, fact166, realises179⟩
-- 00000000000101000000100: sum(long-ray, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness227 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises227 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058816 : Nat).testBit i.val) :=
  Core.mk_realises 1058816 (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_true fact178) (dec_false fact179) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_false fact188) (dec_false fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow227 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact190, realises227⟩
-- 10001000000101000000100: sum(long-ray, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  Core.mk_realises 1058833 (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_false fact203) (dec_true fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact214, realises230⟩
-- 11001000000101000000100: sum(long-ray, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  Core.mk_realises 1058835 (dec_true fact215) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_true fact226) (dec_false fact227) (dec_true fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_false fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact238, realises231⟩
-- 00000000000111000000100: open-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness235 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact239, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises235 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false fact239) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact252) (dec_true fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_false fact263)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow235 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact264, realises235⟩
-- 00000000000101010000100: sum(long-ray, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness279 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises279 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  Core.mk_realises 1091584 (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_true fact276) (dec_false fact277) (dec_true fact278) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow279 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact288, realises279⟩
-- 00001000000101010000100: sum(long-ray, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises281 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  Core.mk_realises 1091600 (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_true fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_false fact311)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact312, realises281⟩
-- 10001000000101010000100: sum(long-ray, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness282 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises282 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  Core.mk_realises 1091601 (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_true fact326) (dec_false fact327) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_false fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact336, realises282⟩
-- 11001000000101010000100: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness283 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises283 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  Core.mk_realises 1091603 (dec_true fact337) (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_true fact350) (dec_false fact351) (dec_true fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact357) (dec_false fact358) (dec_false fact359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, fact360, realises283⟩
-- 00000000000111010000100: open-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness287 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact361, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises287 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  Core.mk_realises 1095680 (dec_false fact361) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_true fact374) (dec_true fact375) (dec_false fact376) (dec_true fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_false fact383) (dec_false fact384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact385, realises287⟩
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact386, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact386) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_true fact398) (dec_true fact399) (dec_true fact400) (dec_false fact401) (dec_true fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_true fact407) (dec_false fact408) (dec_false fact409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact410, realises290⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact1233, Shared02.fact1239, fact27, fact29, Shared02.fact1228, fact31, fact33, fact411, fact412, fact413, fact414, Shared02.fact1225, fact53, fact55, fact415, fact58, fact416, fact417, fact418, fact419, fact421, fact423, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true Shared02.fact1233) (dec_false Shared02.fact1239) (dec_false fact27) (dec_false fact29) (dec_false Shared02.fact1228) (dec_false fact31) (dec_false fact33) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_true Shared02.fact1225) (dec_false fact53) (dec_true fact55) (dec_false fact415) (dec_false fact58) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_true fact421) (dec_true fact423) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact1237, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true fact435) (dec_false fact436) (dec_true fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_true fact445) (dec_false fact446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact447, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact448, fact449, fact450, fact451, fact453, fact455, fact457, fact458, fact460, fact462, fact464, fact466, fact468, fact470, fact472, fact474, fact476, fact477, fact478, fact480, fact482, fact484, fact486⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact453) (dec_false fact455) (dec_false fact457) (dec_false fact458) (dec_false fact460) (dec_false fact462) (dec_false fact464) (dec_true fact466) (dec_false fact468) (dec_true fact470) (dec_true fact472) (dec_false fact474) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact480) (dec_true fact482) (dec_true fact484) (dec_false fact486)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact488, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact489, fact490, fact491, fact492, fact452, fact454, fact456, fact493, fact459, fact461, fact463, fact465, fact467, fact469, fact471, fact473, fact475, fact494, fact495, fact479, fact481, fact483, fact485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact452) (dec_false fact454) (dec_false fact456) (dec_false fact493) (dec_false fact459) (dec_false fact461) (dec_false fact463) (dec_true fact465) (dec_false fact467) (dec_true fact469) (dec_true fact471) (dec_false fact473) (dec_false fact475) (dec_false fact494) (dec_false fact495) (dec_false fact479) (dec_true fact481) (dec_true fact483) (dec_false fact485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact487, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact496, fact497, fact498, fact499, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact509, fact513, fact515, fact517, fact519, fact521, fact522, fact523, fact525, fact527, fact529, fact530⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_true fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_true fact509) (dec_false fact513) (dec_true fact515) (dec_true fact517) (dec_false fact519) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact525) (dec_true fact527) (dec_true fact529) (dec_false fact530)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact532, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_true fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_true fact544) (dec_false fact545) (dec_true fact546) (dec_true fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact553) (dec_true fact554) (dec_false fact555)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact556, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_true fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_true fact577) (dec_true fact578) (dec_false fact579)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact580, realises372⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact581, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact581) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_true fact594) (dec_false fact595) (dec_false fact596) (dec_true fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_true fact602) (dec_true fact603) (dec_false fact604)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact605, realises381⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact127, fact126, fact130, fact125, fact133, fact135, fact137, fact609, fact610, fact614, fact613, fact615, fact618, fact612, fact619, fact147, fact620, fact153, fact622, fact156, fact616, fact623, fact163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact127) (dec_true fact126) (dec_true fact130) (dec_true fact125) (dec_true fact133) (dec_true fact135) (dec_true fact137) (dec_false fact609) (dec_false fact610) (dec_false fact614) (dec_false fact613) (dec_false fact615) (dec_false fact618) (dec_false fact612) (dec_false fact619) (dec_true fact147) (dec_false fact620) (dec_false fact153) (dec_false fact622) (dec_true fact156) (dec_true fact616) (dec_true fact623) (dec_false fact163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact165, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact624, fact625, fact626, fact627, fact629, fact631, fact633, fact634, fact636, fact638, fact640, fact642, fact644, fact646, fact648, fact650, fact652, fact653, fact654, fact656, fact658, fact660, fact662⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact629) (dec_false fact631) (dec_false fact633) (dec_false fact634) (dec_false fact636) (dec_false fact638) (dec_false fact640) (dec_true fact642) (dec_false fact644) (dec_true fact646) (dec_true fact648) (dec_true fact650) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_true fact656) (dec_true fact658) (dec_true fact660) (dec_false fact662)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact664, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact665, fact666, fact667, fact668, fact628, fact630, fact632, fact669, fact635, fact637, fact639, fact641, fact643, fact645, fact647, fact649, fact651, fact670, fact671, fact655, fact657, fact659, fact661⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact628) (dec_false fact630) (dec_false fact632) (dec_false fact669) (dec_false fact635) (dec_false fact637) (dec_false fact639) (dec_true fact641) (dec_false fact643) (dec_true fact645) (dec_true fact647) (dec_true fact649) (dec_false fact651) (dec_false fact670) (dec_false fact671) (dec_true fact655) (dec_true fact657) (dec_true fact659) (dec_false fact661)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact663, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_true fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_false fact684) (dec_true fact685) (dec_true fact686) (dec_true fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691) (dec_true fact692) (dec_true fact693) (dec_false fact694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact695, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_true fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_false fact708) (dec_true fact709) (dec_true fact710) (dec_true fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_true fact715) (dec_true fact716) (dec_true fact717) (dec_false fact718)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact719, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact730, fact732, fact733, fact734, fact735, fact736, fact738, fact739, fact740, fact741, fact743, fact744, fact745, fact746⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_true fact728) (dec_true fact730) (dec_true fact732) (dec_true fact733) (dec_false fact734) (dec_true fact735) (dec_true fact736) (dec_true fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_true fact743) (dec_true fact744) (dec_true fact745) (dec_false fact746)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact747, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact748, Shared00.fact931, Shared00.fact922, Shared00.fact932, Shared00.fact919, Shared00.fact933, Shared00.fact929, fact749, Shared00.fact927, fact729, fact731, Shared00.fact918, Shared00.fact916, Shared00.fact923, Shared00.fact917, fact737, Shared00.fact924, Shared00.fact934, Shared00.fact920, fact742, Shared00.fact921, Shared00.fact928, Shared00.fact915⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact748) (dec_false Shared00.fact931) (dec_false Shared00.fact922) (dec_false Shared00.fact932) (dec_false Shared00.fact919) (dec_false Shared00.fact933) (dec_false Shared00.fact929) (dec_true fact749) (dec_true Shared00.fact927) (dec_true fact729) (dec_true fact731) (dec_true Shared00.fact918) (dec_false Shared00.fact916) (dec_true Shared00.fact923) (dec_true Shared00.fact917) (dec_true fact737) (dec_false Shared00.fact924) (dec_false Shared00.fact934) (dec_false Shared00.fact920) (dec_true fact742) (dec_true Shared00.fact921) (dec_true Shared00.fact928) (dec_false Shared00.fact915)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared00.fact930, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact750, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact750) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_true fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_true fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_true fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_true fact770) (dec_true fact771) (dec_true fact772) (dec_false fact773)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact774, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact775, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact775) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_true fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_true fact787) (dec_true fact788) (dec_true fact789) (dec_true fact790) (dec_true fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_true fact795) (dec_true fact796) (dec_true fact797) (dec_false fact798)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact799, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact800, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact800) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_true fact811) (dec_true fact812) (dec_true fact813) (dec_true fact814) (dec_true fact815) (dec_true fact816) (dec_true fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_true fact821) (dec_true fact822) (dec_true fact823) (dec_false fact824)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact825, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact826, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact826) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834) (dec_true fact835) (dec_true fact836) (dec_true fact837) (dec_true fact838) (dec_true fact839) (dec_true fact840) (dec_true fact841) (dec_true fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846) (dec_true fact847) (dec_true fact848) (dec_false fact849)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact850, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact851, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact851) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864) (dec_false fact865) (dec_true fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_true fact875)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact876, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact877, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false fact877) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_true fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_true fact890) (dec_false fact891) (dec_true fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact902, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact903, fact904, fact905, fact906, fact907, fact909, fact908, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_true fact907) (dec_true fact909) (dec_true fact908) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_true fact914) (dec_false fact915) (dec_true fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact926, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact927, fact929, fact930, fact931, fact933, fact936, fact935, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact955⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact927) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_true fact933) (dec_true fact936) (dec_true fact935) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_true fact941) (dec_true fact942) (dec_true fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_true fact955)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact956, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact957, fact958, fact959, fact960, fact961, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_true fact961) (dec_true fact963) (dec_true fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_true fact969) (dec_true fact970) (dec_true fact971) (dec_false fact972) (dec_true fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_true fact981)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact982, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨Shared03.fact327, Shared03.fact326, fact41, fact983, fact932, fact962, fact934, fact36, fact38, fact49, fact51, Shared03.fact324, Shared03.fact317, Shared03.fact323, fact48, fact973, fact63, fact47, fact67, fact72, fact77, fact80, fact954⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true Shared03.fact327) (dec_true Shared03.fact326) (dec_true fact41) (dec_true fact983) (dec_true fact932) (dec_true fact962) (dec_true fact934) (dec_false fact36) (dec_false fact38) (dec_false fact49) (dec_false fact51) (dec_true Shared03.fact324) (dec_true Shared03.fact317) (dec_true Shared03.fact323) (dec_false fact48) (dec_true fact973) (dec_false fact63) (dec_false fact47) (dec_false fact67) (dec_false fact72) (dec_false fact77) (dec_false fact80) (dec_true fact954)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, Shared03.fact329, realises629⟩
-- 00000000000101000000101: closed-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness756 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises756 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  Core.mk_realises 5253120 (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_true fact995) (dec_false fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_true fact1004) (dec_false fact1005) (dec_true fact1006)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow756 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1007, realises756⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1008, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact1008) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_true fact1020) (dec_false fact1021) (dec_true fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_true fact1029) (dec_false fact1030) (dec_true fact1031)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1032, realises759⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1033, fact1034, fact1035, fact1036, fact1037, fact1039, fact1038, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037) (dec_true fact1039) (dec_true fact1038) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044) (dec_false fact1045) (dec_true fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_true fact1053) (dec_false fact1054) (dec_true fact1055)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1056, realises761⟩
-- 00000000000111000000101: closed-extension(open-extension(sum(long-ray, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness768 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1057, fact1059, fact1061, fact1065, fact1058, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1060, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises768 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  Core.mk_realises 5257216 (dec_false fact1057) (dec_false fact1059) (dec_false fact1061) (dec_false fact1065) (dec_false fact1058) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_true fact1072) (dec_true fact1073) (dec_true fact1074) (dec_false fact1075) (dec_false fact1060) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_true fact1082)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow768 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1083, realises768⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_true fact1095) (dec_false fact1096) (dec_true fact1097) (dec_false fact1098) (dec_true fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_true fact1104) (dec_false fact1105) (dec_true fact1106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1107, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1108, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact1108) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_true fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_true fact1120) (dec_false fact1121) (dec_true fact1122) (dec_false fact1123) (dec_true fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_true fact1129) (dec_false fact1130) (dec_true fact1131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1132, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_true fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_true fact1144) (dec_false fact1145) (dec_true fact1146) (dec_false fact1147) (dec_true fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1154) (dec_true fact1155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1156, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_true fact1161) (dec_true fact1162) (dec_true fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_true fact1168) (dec_false fact1169) (dec_true fact1170) (dec_false fact1171) (dec_true fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_true fact1179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1180, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_true fact1185) (dec_true fact1186) (dec_true fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_false fact1193) (dec_true fact1194) (dec_false fact1195) (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_true fact1203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1204, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared03.fact349, Shared03.fact332, Shared03.fact337, Shared03.fact331, Shared03.fact358, Shared03.fact366, Shared03.fact364, Shared03.fact336, Shared03.fact362, Shared03.fact343, Shared03.fact350, Shared03.fact354, Shared03.fact352, Shared03.fact353, Shared03.fact342, Shared03.fact351, Shared03.fact361, Shared03.fact341, Shared03.fact359, Shared03.fact357, Shared03.fact360, Shared03.fact363, Shared03.fact348⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared03.fact349) (dec_true Shared03.fact332) (dec_true Shared03.fact337) (dec_true Shared03.fact331) (dec_true Shared03.fact358) (dec_true Shared03.fact366) (dec_true Shared03.fact364) (dec_false Shared03.fact336) (dec_false Shared03.fact362) (dec_false Shared03.fact343) (dec_false Shared03.fact350) (dec_true Shared03.fact354) (dec_false Shared03.fact352) (dec_true Shared03.fact353) (dec_false Shared03.fact342) (dec_true Shared03.fact351) (dec_false Shared03.fact361) (dec_false Shared03.fact341) (dec_false Shared03.fact359) (dec_false Shared03.fact357) (dec_true Shared03.fact360) (dec_false Shared03.fact363) (dec_true Shared03.fact348)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared03.fact365, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_true fact1209) (dec_true fact1210) (dec_true fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_true fact1217) (dec_true fact1218) (dec_false fact1219) (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_true fact1225) (dec_false fact1226) (dec_true fact1227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1228, realises842⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true fact1249) (dec_true fact1250) (dec_true fact1251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1252, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact1257) (dec_true fact1258) (dec_true fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273) (dec_true fact1274) (dec_true fact1275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1276, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1277, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1277) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_true fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_true fact1300) (dec_true fact1301) (dec_true fact1302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1303, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1304, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1304) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_true fact1311) (dec_true fact1312) (dec_true fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_true fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_true fact1327) (dec_true fact1328) (dec_true fact1329)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1330, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1331, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1331) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact1343) (dec_false fact1344) (dec_true fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352) (dec_true fact1353) (dec_true fact1354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1355, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1356, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1356) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_true fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_false fact1369) (dec_true fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_true fact1377) (dec_true fact1378) (dec_true fact1379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1380, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1381, fact1382, fact1383, fact1384, fact1385, fact1387, fact1386, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_true fact1385) (dec_true fact1387) (dec_true fact1386) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_false fact1393) (dec_true fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_true fact1401) (dec_true fact1402) (dec_true fact1403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1404, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_true fact1409) (dec_true fact1410) (dec_true fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_false fact1417) (dec_true fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_true fact1425) (dec_true fact1426) (dec_true fact1427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1428, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared02.fact423, Shared03.fact1218, Shared02.fact438, Shared02.fact442, Shared03.fact1219, fact5, Shared02.fact440, Shared02.fact419, Shared02.fact439, Shared02.fact418, Shared02.fact424, Shared03.fact1215, Shared02.fact428, Shared03.fact1214, Shared02.fact417, Shared02.fact425, Shared02.fact436, Shared02.fact443, Shared02.fact437, Shared02.fact434, fact420, fact422, Shared02.fact421⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared02.fact423) (dec_true Shared03.fact1218) (dec_false Shared02.fact438) (dec_false Shared02.fact442) (dec_true Shared03.fact1219) (dec_true fact5) (dec_true Shared02.fact440) (dec_false Shared02.fact419) (dec_false Shared02.fact439) (dec_false Shared02.fact418) (dec_false Shared02.fact424) (dec_true Shared03.fact1215) (dec_false Shared02.fact428) (dec_true Shared03.fact1214) (dec_false Shared02.fact417) (dec_false Shared02.fact425) (dec_false Shared02.fact436) (dec_false Shared02.fact443) (dec_false Shared02.fact437) (dec_false Shared02.fact434) (dec_true fact420) (dec_true fact422) (dec_true Shared02.fact421)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared03.fact1224, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1429, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1429) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_true fact1443) (dec_false fact1444) (dec_true fact1445) (dec_true fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_true fact1452) (dec_true fact1453) (dec_true fact1454)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1455, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1456, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1456) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_true fact1468) (dec_false fact1469) (dec_true fact1470) (dec_true fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_true fact1477) (dec_true fact1478) (dec_true fact1479)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1480, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1481, fact1482, fact1483, fact1484, fact1485, fact1488, fact1489, fact1490, fact1492, fact1494, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1485) (dec_true fact1488) (dec_true fact1489) (dec_false fact1490) (dec_false fact1492) (dec_false fact1494) (dec_false fact1496) (dec_true fact1497) (dec_false fact1498) (dec_true fact1499) (dec_true fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_true fact1507) (dec_true fact1509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1510, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1511, fact1512, fact1513, fact1514, fact500, fact1487, fact1486, fact1515, fact1491, fact1493, fact1495, fact508, fact512, fact514, fact516, fact518, fact520, fact1516, fact1517, fact524, fact526, fact528, fact1508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_true fact500) (dec_true fact1487) (dec_true fact1486) (dec_false fact1515) (dec_false fact1491) (dec_false fact1493) (dec_false fact1495) (dec_true fact508) (dec_false fact512) (dec_true fact514) (dec_true fact516) (dec_false fact518) (dec_false fact520) (dec_false fact1516) (dec_false fact1517) (dec_false fact524) (dec_true fact526) (dec_true fact528) (dec_true fact1508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact531, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨Shared01.fact944, fact1518, fact1519, fact1520, Shared01.fact917, Shared01.fact947, Shared01.fact942, Shared01.fact890, Shared01.fact935, Shared01.fact897, Shared01.fact901, Shared01.fact911, fact1521, Shared01.fact927, Shared01.fact908, Shared01.fact906, Shared01.fact932, fact1522, Shared01.fact921, Shared01.fact915, Shared01.fact926, Shared01.fact938, Shared01.fact900⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true Shared01.fact944) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false Shared01.fact917) (dec_false Shared01.fact947) (dec_false Shared01.fact942) (dec_false Shared01.fact890) (dec_false Shared01.fact935) (dec_false Shared01.fact897) (dec_false Shared01.fact901) (dec_false Shared01.fact911) (dec_false fact1521) (dec_false Shared01.fact927) (dec_false Shared01.fact908) (dec_true Shared01.fact906) (dec_false Shared01.fact932) (dec_false fact1522) (dec_false Shared01.fact921) (dec_false Shared01.fact915) (dec_true Shared01.fact926) (dec_true Shared01.fact938) (dec_true Shared01.fact900)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared01.fact946, realises952⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1523, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1523) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_true fact1535) (dec_false fact1536) (dec_true fact1537) (dec_true fact1538) (dec_true fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_true fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1547, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1548, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1548) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1560) (dec_false fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_true fact1568) (dec_true fact1569) (dec_true fact1570) (dec_true fact1571)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1572, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_true fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_true fact1584) (dec_false fact1585) (dec_true fact1586) (dec_true fact1587) (dec_true fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594) (dec_true fact1595)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1596, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_true fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_true fact1608) (dec_false fact1609) (dec_true fact1610) (dec_true fact1611) (dec_true fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_true fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1620, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared00.fact963, Shared00.fact965, Shared00.fact959, Shared00.fact966, fact1621, fact1622, fact1623, Shared00.fact938, fact1624, Shared00.fact940, Shared00.fact942, Shared00.fact952, Shared00.fact947, Shared00.fact960, Shared00.fact949, Shared00.fact946, Shared00.fact961, Shared00.fact967, Shared00.fact955, Shared00.fact954, Shared00.fact958, Shared00.fact962, fact1625⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared00.fact963) (dec_false Shared00.fact965) (dec_false Shared00.fact959) (dec_false Shared00.fact966) (dec_true fact1621) (dec_true fact1622) (dec_true fact1623) (dec_false Shared00.fact938) (dec_true fact1624) (dec_true Shared00.fact940) (dec_true Shared00.fact942) (dec_true Shared00.fact952) (dec_false Shared00.fact947) (dec_true Shared00.fact960) (dec_true Shared00.fact949) (dec_true Shared00.fact946) (dec_false Shared00.fact961) (dec_false Shared00.fact967) (dec_false Shared00.fact955) (dec_true Shared00.fact954) (dec_true Shared00.fact958) (dec_true Shared00.fact962) (dec_true fact1625)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared00.fact964, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared02.fact412, Shared03.fact1084, Shared03.fact1069, Shared03.fact1089, Shared03.fact1074, Shared02.fact416, Shared02.fact410, Shared03.fact110, Shared03.fact1075, Shared03.fact1057, Shared03.fact1073, Shared03.fact112, Shared03.fact102, Shared03.fact111, Shared03.fact1058, Shared03.fact92, Shared03.fact151, Shared03.fact1068, Shared03.fact1061, Shared03.fact124, Shared03.fact1063, Shared03.fact1077, Shared03.fact1053⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared02.fact412) (dec_false Shared03.fact1084) (dec_false Shared03.fact1069) (dec_false Shared03.fact1089) (dec_true Shared03.fact1074) (dec_true Shared02.fact416) (dec_true Shared02.fact410) (dec_true Shared03.fact110) (dec_true Shared03.fact1075) (dec_true Shared03.fact1057) (dec_true Shared03.fact1073) (dec_true Shared03.fact112) (dec_false Shared03.fact102) (dec_true Shared03.fact111) (dec_true Shared03.fact1058) (dec_true Shared03.fact92) (dec_false Shared03.fact151) (dec_false Shared03.fact1068) (dec_false Shared03.fact1061) (dec_true Shared03.fact124) (dec_true Shared03.fact1063) (dec_true Shared03.fact1077) (dec_true Shared03.fact1053)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact174, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1626, fact1627, fact1629, fact1633, fact1634, fact1628, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1626) (dec_false fact1627) (dec_false fact1629) (dec_false fact1633) (dec_true fact1634) (dec_false fact1628) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_true fact1640) (dec_true fact1641) (dec_true fact1642) (dec_true fact1643) (dec_true fact1644) (dec_false fact1645) (dec_false fact1648) (dec_false fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652) (dec_true fact1653)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1654, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1655, fact1667, fact1669, fact1672, fact1673, fact1668, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1655) (dec_false fact1667) (dec_false fact1669) (dec_false fact1672) (dec_true fact1673) (dec_false fact1668) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_true fact1679) (dec_true fact1680) (dec_true fact1681) (dec_true fact1682) (dec_true fact1683) (dec_false fact1684) (dec_false fact1686) (dec_false fact1687) (dec_true fact1688) (dec_true fact1689) (dec_true fact1690) (dec_true fact1691)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1692, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1693, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1693) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_true fact1698) (dec_true fact1699) (dec_true fact1700) (dec_false fact1701) (dec_true fact1702) (dec_true fact1703) (dec_true fact1704) (dec_true fact1705) (dec_true fact1706) (dec_true fact1707) (dec_true fact1708) (dec_true fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_true fact1713) (dec_true fact1714) (dec_true fact1715) (dec_true fact1716)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1717, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_true fact1722) (dec_true fact1723) (dec_true fact1724) (dec_true fact1725) (dec_true fact1726) (dec_true fact1727) (dec_true fact1728) (dec_true fact1729) (dec_true fact1730) (dec_true fact1731) (dec_true fact1732) (dec_true fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_true fact1737) (dec_true fact1738) (dec_true fact1739) (dec_true fact1740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1741, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
