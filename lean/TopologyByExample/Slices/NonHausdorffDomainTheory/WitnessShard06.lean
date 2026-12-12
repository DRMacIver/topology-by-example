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
public import TopologyByExample.Theorems.ClosedRayTopologies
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
private noncomputable abbrev sp14 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp17 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp19 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp21 := (TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp23 := (OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))
private noncomputable abbrev sp31 := (TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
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
private noncomputable abbrev sp56 := (TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp57 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp58 := TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp59 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp60 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp61 := TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp62 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp63 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (TopologyByExample.MetricFan)
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp67 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := (TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp69 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp70 := TopologyByExample.LineWithOrigins Bool
private theorem fact0 : TopologyByExample.TDSpace (sp12) :=
  propLogic50 _ _ _ Shared03.fact363 Shared01.fact415 («conditional_rule.sum-t-d» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp12)) :=
  propLogic37 _ _ _ Shared01.fact417 («conditional_rule.sum-t1» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic28 _ _ _ Shared03.fact378 («conditional_rule.sum-kc-space» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp12)) :=
  propLogic28 _ _ _ Shared03.fact382 («conditional_rule.sum-t2» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp12) :=
  propLogic50 _ _ _ Shared03.fact375 Shared01.fact408 («conditional_rule.sum-d-space» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic0 _ _ Shared03.fact380 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp70)))
private theorem fact6 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic50 _ _ _ fact5 Shared01.fact418 («conditional_rule.sum-well-filtered» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic37 _ _ _ Shared01.fact414 («conditional_rule.sum-sober» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic28 _ _ _ Shared03.fact359 («conditional_rule.sum-alexandrov» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic28 _ _ _ Shared03.fact379 («conditional_rule.sum-scott» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic28 _ _ _ Shared03.fact358 («conditional_rule.sum-b-space» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic28 _ _ _ Shared03.fact364 («conditional_rule.sum-c-space» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic37 _ _ _ Shared01.fact406 («conditional_rule.sum-core-compact» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(CompactSpace (sp12)) :=
  propLogic28 _ _ _ Shared03.fact368 («conditional_rule.sum-compact» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic37 _ _ _ Shared01.fact410 («conditional_rule.sum-locally-compact» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(PrespectralSpace (sp12)) :=
  propLogic28 _ _ _ Shared03.fact357 («conditional_rule.sum-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic28 _ _ _ Shared03.fact365 («conditional_rule.sum-coherent» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic28 _ _ _ Shared03.fact376 («conditional_rule.sum-noetherian» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic28 _ _ _ Shared03.fact383 («conditional_rule.sum-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Finite (sp12)) :=
  propLogic28 _ _ _ Shared03.fact377 («conditional_rule.sum-finite» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(Countable (sp12)) :=
  propLogic28 _ _ _ Shared03.fact374 («conditional_rule.sum-countable» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(FirstCountableTopology (sp12)) :=
  propLogic37 _ _ _ Shared01.fact409 («conditional_rule.sum-first-countable» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(SecondCountableTopology (sp12)) :=
  propLogic37 _ _ _ Shared01.fact413 («conditional_rule.sum-second-countable» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : ¬(BaireSpace (sp12)) :=
  propLogic37 _ _ _ Shared01.fact404 («conditional_rule.sum-baire» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact24 : T0Space (sp12) :=
  propLogic50 _ _ _ Shared03.fact381 Shared01.fact416 («conditional_rule.sum-t0» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition25 : Nonempty (sp70) := by
  have h54 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h54
  have h55 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h54
    exact (inferInstance))
  let : Nonempty Bool := h55
  have h53 : Nonempty (sp70) := (by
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
private theorem fact27 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h56 : Nonempty (sp70) := condition25
  have _h58 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic53 _ _ _ Shared03.fact378 («conditional_rule.product-kc-space-factors» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic29 _ _ _ fact27 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := (sp52)))
private theorem fact29 : ¬(T2Space (sp52)) :=
  have _h63 : Nonempty (sp70) := condition25
  have _h64 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic28 _ _ _ Shared03.fact382 («conditional_rule.product-t2» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact30 : ¬(T2Space (sp23)) :=
  propLogic29 _ _ _ fact29 («conditional_rule.sum-t2» (X := (sp69)) (Y := (sp52)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  have _h69 : Nonempty (sp70) := condition25
  have _h70 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic54 _ _ _ _ _ Shared03.fact1140 («conditional_rule.product-well-filtered-transfers» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact32 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic29 _ _ _ fact31 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := (sp52)))
private theorem fact33 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  have _h75 : Nonempty (sp70) := condition25
  have _h76 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic37 _ _ _ Shared03.fact1141 («conditional_rule.product-sober» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact34 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic29 _ _ _ fact33 («conditional_rule.sum-sober» (X := (sp69)) (Y := (sp52)))
private theorem fact35 : ¬(LocallyPathConnectedSpace (sp69)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact36 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp69)))
private theorem fact37 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic33 _ _ _ fact36 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := (sp52)))
private theorem fact38 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic7 _ _ _ Shared02.fact237 fact36 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp69)))
private theorem fact39 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic33 _ _ _ fact38 («conditional_rule.sum-scott» (X := (sp69)) (Y := (sp52)))
private theorem fact40 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact41 : TopologyByExample.KCSpace (sp69) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ Shared03.fact682 fact40 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact42 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact43 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact44 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact45 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact46 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic43 _ _ _ fact43 fact45 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic12 _ _ fact46 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact48 : ¬(PrespectralSpace (sp69)) :=
  propLogic5 _ _ _ fact41 fact47 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp69)))
private theorem fact49 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp69)))
private theorem fact50 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic33 _ _ _ fact49 («conditional_rule.sum-b-space» (X := (sp69)) (Y := (sp52)))
private theorem fact51 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic7 _ _ _ Shared02.fact237 fact36 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp69)))
private theorem fact52 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic33 _ _ _ fact51 («conditional_rule.sum-c-space» (X := (sp69)) (Y := (sp52)))
private theorem fact53 : ¬(CompactSpace (sp52)) :=
  have _h109 : Nonempty (sp70) := condition25
  have _h110 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic28 _ _ _ Shared03.fact368 («conditional_rule.product-compact» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact54 : ¬(CompactSpace (sp23)) :=
  propLogic29 _ _ _ fact53 («conditional_rule.sum-compact» (X := (sp69)) (Y := (sp52)))
private theorem fact55 : LocallyCompactSpace (sp52) :=
  propLogic6 _ _ _ Shared03.fact371 Shared03.fact239 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact56 : LocallyCompactSpace (sp23) :=
  propLogic34 _ _ _ Shared02.fact233 fact55 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := (sp52)))
private theorem fact57 : ¬(PrespectralSpace (sp23)) :=
  propLogic33 _ _ _ fact48 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := (sp52)))
private theorem fact58 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h121 : Nonempty (sp70) := condition25
  have _h122 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic52 _ _ _ _ _ Shared03.fact365 («conditional_rule.product-coherent-transfers» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact59 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic29 _ _ _ fact58 («conditional_rule.sum-coherent» (X := (sp69)) (Y := (sp52)))
private theorem fact60 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact61 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact62 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic13 _ _ fact61 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact63 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic12 _ _ fact62 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic33 _ _ _ fact63 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := (sp52)))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic33 _ _ _ fact47 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := (sp52)))
private theorem fact66 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic13 _ _ fact61 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact67 : ¬(Finite (sp69)) :=
  propLogic14 _ _ fact66 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact68 : ¬(Finite (sp23)) :=
  propLogic33 _ _ _ fact67 («conditional_rule.sum-finite» (X := (sp69)) (Y := (sp52)))
private theorem fact69 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact70 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic13 _ _ fact69 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact71 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact72 : ¬(Countable (sp69)) :=
  propLogic14 _ _ fact71 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact73 : ¬(Countable (sp23)) :=
  propLogic33 _ _ _ fact72 («conditional_rule.sum-countable» (X := (sp69)) (Y := (sp52)))
private theorem fact74 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact75 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact76 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic58 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact77 : ¬(FirstCountableTopology (sp69)) :=
  propLogic117 _ _ _ Shared03.fact683 fact76 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact78 : ¬(FirstCountableTopology (sp23)) :=
  propLogic33 _ _ _ fact77 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := (sp52)))
private theorem fact79 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact80 : ¬(SecondCountableTopology (sp69)) :=
  propLogic12 _ _ fact79 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact81 : ¬(SecondCountableTopology (sp23)) :=
  propLogic33 _ _ _ fact80 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := (sp52)))
private theorem fact82 : ¬(BaireSpace (sp52)) :=
  have _h163 : Nonempty (sp70) := condition25
  have _h164 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic51 _ _ _ _ _ _ _ Shared03.fact753 («conditional_rule.product-baire-transfers» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact83 : ¬(BaireSpace (sp23)) :=
  propLogic29 _ _ _ fact82 («conditional_rule.sum-baire» (X := (sp69)) (Y := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition84 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h170 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h170
private theorem fact85 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h169 : Nonempty (sp70) := condition25
  have _h171 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic62 _ _ _ Shared03.fact16 («conditional_rule.product-kc-space-factors» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic30 _ _ _ fact85 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact87 : ¬(T2Space (sp44)) :=
  have _h176 : Nonempty (sp70) := condition25
  have _h177 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic29 _ _ _ Shared03.fact23 («conditional_rule.product-t2» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact88 : ¬(T2Space (sp19)) :=
  propLogic30 _ _ _ fact87 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact89 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  have _h182 : Nonempty (sp70) := condition25
  have _h183 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic87 _ _ _ _ _ Shared03.fact15 («conditional_rule.product-well-filtered-transfers» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact90 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic30 _ _ _ fact89 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact91 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  have _h188 : Nonempty (sp70) := condition25
  have _h189 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic29 _ _ _ Shared03.fact20 («conditional_rule.product-sober» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact92 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic30 _ _ _ fact91 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact93 : ¬(AlexandrovDiscrete (sp44)) :=
  have _h194 : Nonempty (sp70) := condition25
  have _h195 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic29 _ _ _ Shared03.fact1 («conditional_rule.product-alexandrov» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact94 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic30 _ _ _ fact93 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact95 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  have _h200 : Nonempty (sp70) := condition25
  have _h201 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic87 _ _ _ _ _ Shared03.fact18 («conditional_rule.product-scott-transfers» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact96 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic30 _ _ _ fact95 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact97 : ¬(TopologyByExample.BSpace (sp44)) :=
  have _h206 : Nonempty (sp70) := condition25
  have _h207 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic29 _ _ _ Shared03.fact3 («conditional_rule.product-b-space» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact98 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic30 _ _ _ fact97 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact99 : ¬(TopologyByExample.CSpace (sp44)) :=
  have _h212 : Nonempty (sp70) := condition25
  have _h213 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic29 _ _ _ Shared03.fact2 («conditional_rule.product-c-space» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact100 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic30 _ _ _ fact99 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact101 : ¬(CompactSpace (sp44)) :=
  have _h218 : Nonempty (sp70) := condition25
  have _h219 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic33 _ _ _ Shared03.fact368 («conditional_rule.product-compact» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact102 : ¬(CompactSpace (sp19)) :=
  propLogic30 _ _ _ fact101 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact103 : LocallyCompactSpace (sp44) :=
  propLogic41 _ _ _ Shared03.fact371 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact104 : LocallyCompactSpace (sp19) :=
  propLogic35 _ _ _ Shared03.fact880 fact103 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact105 : ¬(PrespectralSpace (sp44)) :=
  have _h228 : Nonempty (sp70) := condition25
  have _h229 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic33 _ _ _ Shared03.fact357 («conditional_rule.product-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact106 : ¬(PrespectralSpace (sp19)) :=
  propLogic30 _ _ _ fact105 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact107 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  have _h234 : Nonempty (sp70) := condition25
  have _h235 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic65 _ _ _ _ _ Shared03.fact365 («conditional_rule.product-coherent-transfers» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact108 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic30 _ _ _ fact107 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact109 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  have _h240 : Nonempty (sp70) := condition25
  have _h241 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic33 _ _ _ Shared03.fact376 («conditional_rule.product-noetherian» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact110 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic30 _ _ _ fact109 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact111 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h246 : Nonempty (sp70) := condition25
  have _h247 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic29 _ _ _ Shared03.fact25 («conditional_rule.product-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact112 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic30 _ _ _ fact111 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact113 : ¬(Finite (sp44)) :=
  have _h252 : Nonempty (sp70) := condition25
  have _h253 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic29 _ _ _ Shared03.fact14 («conditional_rule.product-finite» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact114 : ¬(Finite (sp19)) :=
  propLogic30 _ _ _ fact113 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact115 : ¬(Countable (sp44)) :=
  have _h258 : Nonempty (sp70) := condition25
  have _h259 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic33 _ _ _ Shared03.fact374 («conditional_rule.product-countable» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact116 : ¬(Countable (sp19)) :=
  propLogic30 _ _ _ fact115 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact117 : ¬(FirstCountableTopology (sp44)) :=
  have _h264 : Nonempty (sp70) := condition25
  propLogic12 _ _ Shared03.fact0 («conditional_rule.product-first-countable-second-factor» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact118 : ¬(FirstCountableTopology (sp19)) :=
  propLogic30 _ _ _ fact117 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact119 : ¬(SecondCountableTopology (sp44)) :=
  have _h269 : Nonempty (sp70) := condition25
  propLogic12 _ _ Shared03.fact19 («conditional_rule.product-second-countable-second-factor» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact120 : ¬(SecondCountableTopology (sp19)) :=
  propLogic30 _ _ _ fact119 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact121 : ¬(BaireSpace (sp44)) :=
  have _h274 : Nonempty (sp70) := condition25
  have _h275 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition84
  propLogic88 _ _ _ _ _ _ _ Shared03.fact4 («conditional_rule.product-baire-transfers» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact122 : ¬(BaireSpace (sp19)) :=
  propLogic30 _ _ _ fact121 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact123 : TopologyByExample.TDSpace (sp44) :=
  propLogic41 _ _ _ Shared03.fact363 Shared03.fact21 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact124 : T1Space (sp44) :=
  propLogic41 _ _ _ Shared03.fact362 Shared03.fact12 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact126 : T1Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact127 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact128 : TopologyByExample.TDSpace (sp63) :=
  propLogic50 _ _ _ Shared01.fact27 fact127 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact129 : T1Space (sp63) :=
  propLogic50 _ _ _ Shared01.fact23 fact126 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact130 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact131 : TopologyByExample.KCSpace (sp63) :=
  propLogic50 _ _ _ Shared01.fact13 fact130 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact132 : T2Space (sp63) :=
  propLogic50 _ _ _ Shared01.fact12 fact125 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact133 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact134 : TopologyByExample.DSpace (sp63) :=
  propLogic50 _ _ _ Shared01.fact24 fact133 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact135 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact136 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic50 _ _ _ Shared01.fact29 fact135 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact137 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact138 : TopologyByExample.SoberSpace (sp63) :=
  propLogic50 _ _ _ Shared01.fact21 fact137 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact139 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic28 _ _ _ Shared01.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact140 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic28 _ _ _ Shared01.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact141 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic28 _ _ _ Shared01.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact142 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic28 _ _ _ Shared01.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact143 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic28 _ _ _ Shared01.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact144 : ¬(CompactSpace (sp63)) :=
  propLogic28 _ _ _ Shared01.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact145 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic28 _ _ _ Shared01.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact146 : ¬(PrespectralSpace (sp63)) :=
  propLogic28 _ _ _ Shared01.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact147 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact130 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact148 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic50 _ _ _ Shared01.fact14 fact147 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact149 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic28 _ _ _ Shared01.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact150 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact151 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact152 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact153 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic13 _ _ fact152 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact154 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic37 _ _ _ fact153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact155 : ¬(Finite (sp63)) :=
  propLogic28 _ _ _ Shared01.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact156 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact157 : Countable (sp63) :=
  propLogic50 _ _ _ Shared01.fact3 fact156 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact158 : ¬(FirstCountableTopology (sp63)) :=
  propLogic28 _ _ _ Shared01.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact159 : ¬(SecondCountableTopology (sp63)) :=
  propLogic28 _ _ _ Shared01.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact160 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact161 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic49 _ _ _ _ fact156 fact126 fact160 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition162 : Nonempty TopologyByExample.KirchSpace := by
  have h350 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h350
private theorem fact163 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h351 : Nonempty TopologyByExample.KirchSpace := condition162
  propLogic2 _ _ fact161 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact164 : ¬(BaireSpace (sp63)) :=
  propLogic37 _ _ _ fact163 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact165 : T0Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact166 : T0Space (sp63) :=
  propLogic50 _ _ _ Shared01.fact10 fact165 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact167 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact832 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact168 : ¬(T1Space (sp27)) :=
  propLogic29 _ _ _ Shared00.fact835 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact169 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact828 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact170 : ¬(T2Space (sp27)) :=
  propLogic29 _ _ _ Shared00.fact836 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact171 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact826 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact172 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact837 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact173 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact830 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact174 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic33 _ _ _ Shared03.fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact175 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic33 _ _ _ Shared03.fact412 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact176 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic33 _ _ _ Shared03.fact397 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact177 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic33 _ _ _ Shared03.fact399 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact178 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic34 _ _ _ Shared03.fact405 Shared00.fact825 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact179 : ¬(CompactSpace (sp27)) :=
  propLogic33 _ _ _ Shared03.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact180 : LocallyCompactSpace (sp27) :=
  propLogic34 _ _ _ Shared03.fact404 Shared00.fact829 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact181 : ¬(PrespectralSpace (sp27)) :=
  propLogic33 _ _ _ Shared03.fact396 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact182 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact821 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact183 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic33 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact184 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic33 _ _ _ Shared03.fact395 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact185 : ¬(Finite (sp27)) :=
  propLogic33 _ _ _ Shared03.fact409 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact186 : ¬(Countable (sp27)) :=
  propLogic33 _ _ _ Shared03.fact408 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact187 : FirstCountableTopology (sp27) :=
  propLogic34 _ _ _ Shared03.fact410 Shared00.fact827 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact188 : ¬(SecondCountableTopology (sp27)) :=
  propLogic33 _ _ _ Shared03.fact413 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact189 : ¬(BaireSpace (sp27)) :=
  propLogic29 _ _ _ Shared00.fact820 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact190 : T0Space (sp27) :=
  propLogic34 _ _ _ Shared03.fact414 Shared00.fact833 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact191 : TopologyByExample.TDSpace (sp39) :=
  propLogic34 _ _ _ Shared03.fact398 Shared01.fact786 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact192 : ¬(T1Space (sp39)) :=
  propLogic29 _ _ _ Shared01.fact788 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact193 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic29 _ _ _ Shared01.fact778 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact194 : ¬(T2Space (sp39)) :=
  propLogic29 _ _ _ Shared01.fact789 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact195 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic29 _ _ _ Shared01.fact775 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact196 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic29 _ _ _ Shared01.fact790 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact197 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic29 _ _ _ Shared01.fact785 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact198 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic33 _ _ _ Shared03.fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact199 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic33 _ _ _ Shared03.fact412 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact200 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic33 _ _ _ Shared03.fact397 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact201 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic33 _ _ _ Shared03.fact399 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact202 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic34 _ _ _ Shared03.fact405 Shared01.fact769 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact203 : ¬(CompactSpace (sp39)) :=
  propLogic33 _ _ _ Shared03.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact204 : LocallyCompactSpace (sp39) :=
  propLogic34 _ _ _ Shared03.fact404 Shared01.fact779 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact205 : ¬(PrespectralSpace (sp39)) :=
  propLogic33 _ _ _ Shared03.fact396 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact206 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic29 _ _ _ Shared01.fact765 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact207 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic33 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact208 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic33 _ _ _ Shared03.fact395 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact209 : ¬(Finite (sp39)) :=
  propLogic33 _ _ _ Shared03.fact409 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact210 : ¬(Countable (sp39)) :=
  propLogic33 _ _ _ Shared03.fact408 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact211 : FirstCountableTopology (sp39) :=
  propLogic34 _ _ _ Shared03.fact410 Shared01.fact777 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact212 : ¬(SecondCountableTopology (sp39)) :=
  propLogic33 _ _ _ Shared03.fact413 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact213 : ¬(BaireSpace (sp39)) :=
  propLogic29 _ _ _ Shared01.fact761 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact214 : T0Space (sp39) :=
  propLogic34 _ _ _ Shared03.fact414 Shared01.fact787 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact215 : TopologyByExample.TDSpace (sp34) :=
  propLogic35 _ _ _ Shared03.fact398 Shared02.fact655 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact216 : ¬(T1Space (sp34)) :=
  propLogic30 _ _ _ Shared02.fact658 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact217 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact218 : ¬(T2Space (sp34)) :=
  propLogic30 _ _ _ Shared02.fact659 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact219 : TopologyByExample.DSpace TopologyByExample.LongRay :=
  propLogic1 _ _ Shared03.fact386 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact220 : TopologyByExample.DSpace (sp34) :=
  propLogic35 _ _ _ fact219 Shared02.fact641 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact221 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact660 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact222 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact652 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact223 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic26 _ _ _ Shared03.fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact224 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic26 _ _ _ Shared03.fact412 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact225 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic26 _ _ _ Shared03.fact397 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact226 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic26 _ _ _ Shared03.fact399 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact227 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic35 _ _ _ Shared03.fact405 Shared02.fact637 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact228 : ¬(CompactSpace (sp34)) :=
  propLogic26 _ _ _ Shared03.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact229 : LocallyCompactSpace (sp34) :=
  propLogic35 _ _ _ Shared03.fact404 Shared02.fact646 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact230 : ¬(PrespectralSpace (sp34)) :=
  propLogic26 _ _ _ Shared03.fact396 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact231 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact631 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact232 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic26 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact233 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic26 _ _ _ Shared03.fact395 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact234 : ¬(Finite (sp34)) :=
  propLogic26 _ _ _ Shared03.fact409 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact235 : ¬(Countable (sp34)) :=
  propLogic26 _ _ _ Shared03.fact408 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact236 : FirstCountableTopology (sp34) :=
  propLogic35 _ _ _ Shared03.fact410 Shared02.fact644 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact237 : ¬(SecondCountableTopology (sp34)) :=
  propLogic26 _ _ _ Shared03.fact413 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact238 : ¬(BaireSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact628 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact239 : T0Space (sp34) :=
  propLogic35 _ _ _ Shared03.fact414 Shared02.fact656 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact240 : TopologyByExample.TDSpace (sp40) :=
  propLogic35 _ _ _ Shared03.fact398 Shared02.fact584 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact241 : T1Space (sp40) :=
  propLogic35 _ _ _ Shared03.fact386 Shared02.fact587 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact242 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic30 _ _ _ Shared02.fact575 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact243 : ¬(T2Space (sp40)) :=
  propLogic30 _ _ _ Shared02.fact589 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact244 : TopologyByExample.DSpace (sp40) :=
  propLogic35 _ _ _ fact219 Shared02.fact568 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact245 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic30 _ _ _ Shared02.fact590 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact246 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic30 _ _ _ Shared02.fact582 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact247 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic26 _ _ _ Shared03.fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact248 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic26 _ _ _ Shared03.fact412 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact249 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic26 _ _ _ Shared03.fact397 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact250 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic26 _ _ _ Shared03.fact399 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact251 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic35 _ _ _ Shared03.fact405 Shared02.fact564 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact252 : ¬(CompactSpace (sp40)) :=
  propLogic26 _ _ _ Shared03.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact253 : LocallyCompactSpace (sp40) :=
  propLogic35 _ _ _ Shared03.fact404 Shared02.fact576 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact254 : ¬(PrespectralSpace (sp40)) :=
  propLogic26 _ _ _ Shared03.fact396 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact255 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic30 _ _ _ Shared02.fact557 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact256 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic26 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact257 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic26 _ _ _ Shared03.fact395 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact258 : ¬(Finite (sp40)) :=
  propLogic26 _ _ _ Shared03.fact409 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact259 : ¬(Countable (sp40)) :=
  propLogic26 _ _ _ Shared03.fact408 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact260 : FirstCountableTopology (sp40) :=
  propLogic35 _ _ _ Shared03.fact410 Shared02.fact573 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact261 : ¬(SecondCountableTopology (sp40)) :=
  propLogic26 _ _ _ Shared03.fact413 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact262 : ¬(BaireSpace (sp40)) :=
  propLogic30 _ _ _ Shared02.fact554 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact263 : T0Space (sp40) :=
  propLogic35 _ _ _ Shared03.fact414 Shared02.fact586 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact264 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic31 _ _ fact167 («conditional_rule.open-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition265 : Nonempty TopologyByExample.LongRay := by
  have h556 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition266 : Nonempty (sp27) := by
  have h557 : Nonempty TopologyByExample.LongRay := condition265
  let : Nonempty TopologyByExample.LongRay := h557
  have h555 : Nonempty (sp27) := inferInstance
  exact h555
private theorem fact267 : ¬(T1Space (sp8)) :=
  have _h558 : Nonempty (sp27) := condition266
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact268 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h561 : Nonempty (sp27) := condition266
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact269 : ¬(T2Space (sp8)) :=
  have _h564 : Nonempty (sp27) := condition266
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact270 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic31 _ _ fact171 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact271 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic31 _ _ fact172 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact272 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic31 _ _ fact173 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact273 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic31 _ _ fact174 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact274 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic31 _ _ fact175 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact275 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic31 _ _ fact176 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact276 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic31 _ _ fact177 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact277 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic36 _ _ fact178 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact278 : CompactSpace (sp8) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact279 : LocallyCompactSpace (sp8) :=
  propLogic36 _ _ fact180 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact280 : ¬(PrespectralSpace (sp8)) :=
  propLogic31 _ _ fact181 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact281 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic31 _ _ fact182 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact282 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic31 _ _ fact183 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact283 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h593 : Nonempty (sp27) := condition266
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact284 : ¬(Finite (sp8)) :=
  propLogic31 _ _ fact185 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact285 : ¬(Countable (sp8)) :=
  propLogic31 _ _ fact186 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact286 : FirstCountableTopology (sp8) :=
  propLogic36 _ _ fact187 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact287 : ¬(SecondCountableTopology (sp8)) :=
  propLogic31 _ _ fact188 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact288 : ¬(BaireSpace (sp8)) :=
  propLogic31 _ _ fact189 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact289 : T0Space (sp8) :=
  propLogic36 _ _ fact190 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact290 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact1165 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact291 : ¬(T1Space (sp62)) :=
  propLogic37 _ _ _ Shared03.fact1166 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact292 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact1163 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact293 : ¬(T2Space (sp62)) :=
  propLogic37 _ _ _ Shared03.fact1167 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact294 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact509 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact295 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact546 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact296 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact547 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact297 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic28 _ _ _ Shared03.fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact298 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact412 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact299 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact397 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact300 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact399 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact301 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic50 _ _ _ Shared03.fact405 Shared03.fact1161 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact302 : ¬(CompactSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact303 : LocallyCompactSpace (sp62) :=
  propLogic50 _ _ _ Shared03.fact404 Shared03.fact1160 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact304 : ¬(PrespectralSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact396 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact305 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic50 _ _ _ Shared03.fact400 Shared03.fact502 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact306 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact307 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact395 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact308 : ¬(Finite (sp62)) :=
  propLogic28 _ _ _ Shared03.fact409 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact309 : ¬(Countable (sp62)) :=
  propLogic28 _ _ _ Shared03.fact408 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact310 : FirstCountableTopology (sp62) :=
  propLogic50 _ _ _ Shared03.fact410 Shared03.fact520 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact311 : ¬(SecondCountableTopology (sp62)) :=
  propLogic28 _ _ _ Shared03.fact413 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact312 : ¬(BaireSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact1157 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact313 : T0Space (sp62) :=
  propLogic50 _ _ _ Shared03.fact414 Shared03.fact545 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact314 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic30 _ _ _ Shared03.fact854 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact315 : ¬(T1Space (sp43)) :=
  propLogic30 _ _ _ Shared03.fact858 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact316 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic30 _ _ _ Shared03.fact847 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact317 : ¬(T2Space (sp43)) :=
  propLogic30 _ _ _ Shared03.fact860 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact318 : TopologyByExample.DSpace (sp43) :=
  propLogic35 _ _ _ fact219 Shared03.fact838 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact319 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic30 _ _ _ Shared03.fact861 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact320 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic30 _ _ _ Shared03.fact853 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact321 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic26 _ _ _ Shared03.fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact322 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic26 _ _ _ Shared03.fact412 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact323 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic26 _ _ _ Shared03.fact397 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact324 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic26 _ _ _ Shared03.fact399 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact325 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic35 _ _ _ Shared03.fact405 Shared03.fact836 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact326 : ¬(CompactSpace (sp43)) :=
  propLogic26 _ _ _ Shared03.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact327 : LocallyCompactSpace (sp43) :=
  propLogic35 _ _ _ Shared03.fact404 Shared03.fact848 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact328 : ¬(PrespectralSpace (sp43)) :=
  propLogic26 _ _ _ Shared03.fact396 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact329 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic35 _ _ _ Shared03.fact400 Shared03.fact829 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact330 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic26 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact331 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic26 _ _ _ Shared03.fact395 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact332 : ¬(Finite (sp43)) :=
  propLogic26 _ _ _ Shared03.fact409 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact333 : ¬(Countable (sp43)) :=
  propLogic26 _ _ _ Shared03.fact408 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact334 : FirstCountableTopology (sp43) :=
  propLogic35 _ _ _ Shared03.fact410 Shared03.fact845 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact335 : ¬(SecondCountableTopology (sp43)) :=
  propLogic26 _ _ _ Shared03.fact413 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact336 : ¬(BaireSpace (sp43)) :=
  propLogic30 _ _ _ Shared03.fact825 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact337 : T0Space (sp43) :=
  propLogic35 _ _ _ Shared03.fact414 Shared03.fact856 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact338 : TopologyByExample.TDSpace (sp48) :=
  propLogic50 _ _ _ Shared03.fact398 Shared00.fact474 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact339 : ¬(T1Space (sp48)) :=
  propLogic37 _ _ _ Shared00.fact477 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact340 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic37 _ _ _ Shared00.fact467 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact341 : ¬(T2Space (sp48)) :=
  propLogic37 _ _ _ Shared00.fact478 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact342 : TopologyByExample.DSpace (sp48) :=
  propLogic50 _ _ _ fact219 Shared00.fact459 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact343 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic37 _ _ _ Shared00.fact479 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact344 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic37 _ _ _ Shared00.fact473 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact345 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic28 _ _ _ Shared03.fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact346 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact412 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact347 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact397 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact348 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact399 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact349 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic50 _ _ _ Shared03.fact405 Shared00.fact457 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact350 : ¬(CompactSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact351 : LocallyCompactSpace (sp48) :=
  propLogic50 _ _ _ Shared03.fact404 Shared00.fact468 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact352 : ¬(PrespectralSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact396 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact353 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic50 _ _ _ Shared03.fact400 Shared00.fact452 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact354 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact355 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact395 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact356 : ¬(Finite (sp48)) :=
  propLogic28 _ _ _ Shared03.fact409 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact357 : ¬(Countable (sp48)) :=
  propLogic28 _ _ _ Shared03.fact408 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact358 : FirstCountableTopology (sp48) :=
  propLogic50 _ _ _ Shared03.fact410 Shared00.fact466 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact359 : ¬(SecondCountableTopology (sp48)) :=
  propLogic28 _ _ _ Shared03.fact413 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact360 : ¬(BaireSpace (sp48)) :=
  propLogic37 _ _ _ Shared00.fact448 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact361 : T0Space (sp48) :=
  propLogic50 _ _ _ Shared03.fact414 Shared00.fact476 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact362 : TopologyByExample.TDSpace (sp68) :=
  propLogic34 _ _ _ Shared03.fact398 Shared03.fact849 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact363 : T1Space (sp68) :=
  propLogic34 _ _ _ Shared03.fact386 Shared03.fact814 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact364 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact846 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact365 : ¬(T2Space (sp68)) :=
  propLogic29 _ _ _ Shared03.fact859 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact366 : TopologyByExample.DSpace (sp68) :=
  propLogic34 _ _ _ fact219 Shared03.fact815 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact367 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact816 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact368 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact817 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact369 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic29 _ _ _ Shared03.fact811 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact370 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact850 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact371 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact819 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact372 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact818 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact373 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic34 _ _ _ Shared03.fact405 Shared03.fact835 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact374 : ¬(CompactSpace (sp68)) :=
  propLogic33 _ _ _ Shared03.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact375 : LocallyCompactSpace (sp68) :=
  propLogic34 _ _ _ Shared03.fact404 Shared03.fact834 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact376 : ¬(PrespectralSpace (sp68)) :=
  propLogic33 _ _ _ Shared03.fact396 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact377 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic34 _ _ _ Shared03.fact400 Shared02.fact110 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact378 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic33 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact379 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact863 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact380 : ¬(Finite (sp68)) :=
  propLogic29 _ _ _ Shared03.fact841 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact381 : ¬(Countable (sp68)) :=
  propLogic33 _ _ _ Shared03.fact408 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact382 : FirstCountableTopology (sp68) :=
  propLogic34 _ _ _ Shared03.fact410 Shared03.fact844 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact383 : ¬(SecondCountableTopology (sp68)) :=
  propLogic33 _ _ _ Shared03.fact413 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact384 : ¬(BaireSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact824 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact385 : T0Space (sp68) :=
  propLogic34 _ _ _ Shared03.fact414 Shared03.fact855 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact386 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic31 _ _ fact290 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition387 : Nonempty (sp62) := by
  have h803 : Nonempty TopologyByExample.LongRay := condition265
  let : Nonempty TopologyByExample.LongRay := h803
  have h802 : Nonempty (sp62) := inferInstance
  exact h802
private theorem fact388 : ¬(T1Space (sp37)) :=
  have _h804 : Nonempty (sp62) := condition387
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact389 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h807 : Nonempty (sp62) := condition387
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact390 : ¬(T2Space (sp37)) :=
  have _h810 : Nonempty (sp62) := condition387
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact391 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic31 _ _ fact294 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact392 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic31 _ _ fact295 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact393 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic31 _ _ fact296 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact394 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic31 _ _ fact297 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact395 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic31 _ _ fact298 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact396 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic31 _ _ fact299 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact397 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic31 _ _ fact300 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact398 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic36 _ _ fact301 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact399 : CompactSpace (sp37) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact400 : LocallyCompactSpace (sp37) :=
  propLogic36 _ _ fact303 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact401 : ¬(PrespectralSpace (sp37)) :=
  propLogic31 _ _ fact304 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact402 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic36 _ _ fact305 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact403 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic31 _ _ fact306 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact404 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h839 : Nonempty (sp62) := condition387
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact405 : ¬(Finite (sp37)) :=
  propLogic31 _ _ fact308 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact406 : ¬(Countable (sp37)) :=
  propLogic31 _ _ fact309 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact407 : FirstCountableTopology (sp37) :=
  propLogic36 _ _ fact310 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact408 : ¬(SecondCountableTopology (sp37)) :=
  propLogic31 _ _ fact311 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact409 : ¬(BaireSpace (sp37)) :=
  propLogic31 _ _ fact312 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact410 : T0Space (sp37) :=
  propLogic36 _ _ fact313 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact411 : TopologyByExample.TDSpace (sp49) :=
  propLogic36 _ _ fact362 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition412 : Nonempty (sp68) := by
  have h857 : Nonempty TopologyByExample.LongRay := condition265
  let : Nonempty TopologyByExample.LongRay := h857
  have h856 : Nonempty (sp68) := inferInstance
  exact h856
private theorem fact413 : ¬(T1Space (sp49)) :=
  have _h858 : Nonempty (sp68) := condition412
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact414 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h861 : Nonempty (sp68) := condition412
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact415 : ¬(T2Space (sp49)) :=
  have _h864 : Nonempty (sp68) := condition412
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact416 : TopologyByExample.DSpace (sp49) :=
  propLogic36 _ _ fact366 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact417 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic31 _ _ fact367 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact418 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic31 _ _ fact368 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact419 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic31 _ _ fact369 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact420 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic31 _ _ fact370 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact421 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic31 _ _ fact371 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact422 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic31 _ _ fact372 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact423 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic36 _ _ fact373 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact424 : CompactSpace (sp49) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact425 : LocallyCompactSpace (sp49) :=
  propLogic36 _ _ fact375 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact426 : ¬(PrespectralSpace (sp49)) :=
  propLogic31 _ _ fact376 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact427 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic36 _ _ fact377 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact428 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic31 _ _ fact378 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact429 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h893 : Nonempty (sp68) := condition412
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact430 : ¬(Finite (sp49)) :=
  propLogic31 _ _ fact380 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact431 : ¬(Countable (sp49)) :=
  propLogic31 _ _ fact381 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact432 : FirstCountableTopology (sp49) :=
  propLogic36 _ _ fact382 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact433 : ¬(SecondCountableTopology (sp49)) :=
  propLogic31 _ _ fact383 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact434 : ¬(BaireSpace (sp49)) :=
  propLogic31 _ _ fact384 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact435 : T0Space (sp49) :=
  propLogic36 _ _ fact385 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact436 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h908 : Nonempty (sp70) := condition25
  have _h909 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic28 _ _ _ Shared03.fact359 («conditional_rule.product-alexandrov» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact437 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h912 : Nonempty (sp70) := condition25
  have _h913 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic38 _ _ _ _ _ Shared03.fact379 («conditional_rule.product-scott-transfers» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact438 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h916 : Nonempty (sp70) := condition25
  have _h917 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic28 _ _ _ Shared03.fact358 («conditional_rule.product-b-space» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact439 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h920 : Nonempty (sp70) := condition25
  have _h921 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic28 _ _ _ Shared03.fact364 («conditional_rule.product-c-space» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact440 : ¬(PrespectralSpace (sp52)) :=
  have _h924 : Nonempty (sp70) := condition25
  have _h925 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic28 _ _ _ Shared03.fact357 («conditional_rule.product-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact441 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h928 : Nonempty (sp70) := condition25
  have _h929 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic28 _ _ _ Shared03.fact376 («conditional_rule.product-noetherian» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact442 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h932 : Nonempty (sp70) := condition25
  have _h933 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic28 _ _ _ Shared03.fact383 («conditional_rule.product-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact443 : ¬(Finite (sp52)) :=
  have _h936 : Nonempty (sp70) := condition25
  have _h937 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic28 _ _ _ Shared03.fact377 («conditional_rule.product-finite» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact444 : ¬(Countable (sp52)) :=
  have _h940 : Nonempty (sp70) := condition25
  have _h941 : Nonempty TopologyByExample.NatUpperSpace := condition26
  propLogic28 _ _ _ Shared03.fact374 («conditional_rule.product-countable» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact445 : FirstCountableTopology (sp70) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact446 : FirstCountableTopology (sp52) :=
  propLogic6 _ _ _ fact445 Shared03.fact780 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact447 : SecondCountableTopology (sp70) :=
  have h948 : Finite Bool := inferInstance
  let : Finite Bool := h948
  have h949 : Countable Bool := (by
    let I := Bool
    let h_finite := h948
    exact (inferInstance))
  let : Countable Bool := h949
  (by
    let I := Bool
    let h_finite := h948
    let h_countable := h949
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact448 : SecondCountableTopology (sp52) :=
  propLogic6 _ _ _ fact447 Shared03.fact1138 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact449 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic30 _ _ _ Shared03.fact854 («conditional_rule.sum-t-d» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact450 : ¬(T1Space (sp31)) :=
  propLogic30 _ _ _ Shared03.fact858 («conditional_rule.sum-t1» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact451 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic26 _ _ _ Shared03.fact378 («conditional_rule.sum-kc-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact452 : ¬(T2Space (sp31)) :=
  propLogic26 _ _ _ Shared03.fact382 («conditional_rule.sum-t2» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact453 : TopologyByExample.DSpace (sp31) :=
  propLogic35 _ _ _ Shared03.fact375 Shared03.fact838 («conditional_rule.sum-d-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact454 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic30 _ _ _ Shared03.fact861 («conditional_rule.sum-well-filtered» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact455 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic30 _ _ _ Shared03.fact853 («conditional_rule.sum-sober» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact456 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic26 _ _ _ Shared03.fact359 («conditional_rule.sum-alexandrov» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact457 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic26 _ _ _ Shared03.fact379 («conditional_rule.sum-scott» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact458 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic26 _ _ _ Shared03.fact358 («conditional_rule.sum-b-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact459 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic26 _ _ _ Shared03.fact364 («conditional_rule.sum-c-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact460 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic35 _ _ _ Shared03.fact372 Shared03.fact836 («conditional_rule.sum-core-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact461 : ¬(CompactSpace (sp31)) :=
  propLogic26 _ _ _ Shared03.fact368 («conditional_rule.sum-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact462 : LocallyCompactSpace (sp31) :=
  propLogic35 _ _ _ Shared03.fact371 Shared03.fact848 («conditional_rule.sum-locally-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact463 : ¬(PrespectralSpace (sp31)) :=
  propLogic26 _ _ _ Shared03.fact357 («conditional_rule.sum-compact-open-basis» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact464 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic26 _ _ _ Shared03.fact365 («conditional_rule.sum-coherent» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact465 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic26 _ _ _ Shared03.fact376 («conditional_rule.sum-noetherian» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact466 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic26 _ _ _ Shared03.fact383 («conditional_rule.sum-zero-dimensional» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact467 : ¬(Finite (sp31)) :=
  propLogic26 _ _ _ Shared03.fact377 («conditional_rule.sum-finite» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact468 : ¬(Countable (sp31)) :=
  propLogic26 _ _ _ Shared03.fact374 («conditional_rule.sum-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact469 : FirstCountableTopology (sp31) :=
  propLogic35 _ _ _ fact445 Shared03.fact845 («conditional_rule.sum-first-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact470 : SecondCountableTopology (sp31) :=
  propLogic35 _ _ _ fact447 Shared03.fact852 («conditional_rule.sum-second-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact471 : ¬(BaireSpace (sp31)) :=
  propLogic30 _ _ _ Shared03.fact825 («conditional_rule.sum-baire» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact472 : T0Space (sp31) :=
  propLogic35 _ _ _ Shared03.fact381 Shared03.fact856 («conditional_rule.sum-t0» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact473 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact195 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact474 : ¬(T1Space (sp6)) :=
  propLogic26 _ _ _ Shared03.fact857 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact475 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact476 : ¬(T2Space (sp6)) :=
  propLogic26 _ _ _ Shared03.fact1059 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact477 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic30 _ _ _ Shared00.fact560 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact478 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic30 _ _ _ fact477 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact479 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic30 _ _ _ Shared00.fact582 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact480 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic30 _ _ _ fact479 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact481 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic30 _ _ _ Shared00.fact574 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact482 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic30 _ _ _ fact481 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact483 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic26 _ _ _ Shared03.fact208 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact484 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic30 _ _ _ Shared00.fact572 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact485 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic30 _ _ _ fact484 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact486 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic30 _ _ _ Shared00.fact546 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact487 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic30 _ _ _ fact486 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact488 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic30 _ _ _ Shared00.fact548 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact489 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic30 _ _ _ fact488 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact490 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic35 _ _ _ Shared03.fact237 Shared00.fact557 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact491 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic35 _ _ _ Shared03.fact155 fact490 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact492 : ¬(CompactSpace (sp25)) :=
  propLogic26 _ _ _ Shared03.fact231 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact493 : ¬(CompactSpace (sp6)) :=
  propLogic30 _ _ _ fact492 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact494 : LocallyCompactSpace (sp25) :=
  propLogic35 _ _ _ Shared03.fact236 Shared00.fact568 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact495 : LocallyCompactSpace (sp6) :=
  propLogic35 _ _ _ Shared03.fact154 fact494 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact496 : PrespectralSpace (sp25) :=
  propLogic35 _ _ _ Shared03.fact336 Shared00.fact554 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact497 : PrespectralSpace (sp6) :=
  propLogic35 _ _ _ Shared03.fact687 fact496 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact498 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic30 _ _ _ Shared00.fact550 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact499 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic30 _ _ _ fact498 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact500 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic26 _ _ _ Shared03.fact269 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact501 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic30 _ _ _ fact500 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact502 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact1063 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact503 : ¬(Finite (sp6)) :=
  propLogic26 _ _ _ Shared03.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact504 : ¬(Countable (sp25)) :=
  propLogic30 _ _ _ Shared00.fact559 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact505 : ¬(Countable (sp6)) :=
  propLogic30 _ _ _ fact504 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact506 : FirstCountableTopology (sp25) :=
  propLogic35 _ _ _ Shared03.fact340 Shared00.fact565 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact507 : FirstCountableTopology (sp6) :=
  propLogic35 _ _ _ Shared03.fact703 fact506 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact508 : SecondCountableTopology (sp25) :=
  propLogic35 _ _ _ Shared03.fact349 Shared00.fact573 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact509 : SecondCountableTopology (sp6) :=
  propLogic35 _ _ _ Shared03.fact702 fact508 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact510 : ¬(BaireSpace (sp25)) :=
  propLogic30 _ _ _ Shared00.fact547 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact511 : ¬(BaireSpace (sp6)) :=
  propLogic30 _ _ _ fact510 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact512 : T0Space (sp25) :=
  propLogic35 _ _ _ Shared03.fact288 Shared00.fact578 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact513 : T0Space (sp6) :=
  propLogic35 _ _ _ Shared03.fact199 fact512 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact514 : TopologyByExample.TDSpace (sp25) :=
  propLogic35 _ _ _ Shared03.fact352 Shared00.fact576 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact515 : ¬(T1Space (sp25)) :=
  propLogic26 _ _ _ Shared03.fact354 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact516 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic26 _ _ _ Shared03.fact344 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact517 : ¬(T2Space (sp25)) :=
  propLogic26 _ _ _ Shared03.fact355 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact518 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic30 _ _ _ Shared00.fact543 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact519 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic26 _ _ _ Shared03.fact343 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact520 : ¬(Finite (sp25)) :=
  propLogic26 _ _ _ Shared03.fact339 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact521 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic28 _ _ _ Shared03.fact854 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact522 : ¬(T1Space (sp10)) :=
  propLogic28 _ _ _ Shared03.fact858 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact523 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic28 _ _ _ Shared03.fact847 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact524 : ¬(T2Space (sp10)) :=
  propLogic28 _ _ _ Shared03.fact860 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact525 : TopologyByExample.DSpace (sp51) :=
  propLogic41 _ _ _ Shared03.fact338 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact526 : TopologyByExample.DSpace (sp10) :=
  propLogic50 _ _ _ Shared03.fact838 fact525 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact527 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic28 _ _ _ Shared03.fact861 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact528 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic28 _ _ _ Shared03.fact853 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact529 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic28 _ _ _ Shared03.fact813 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact530 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic28 _ _ _ Shared03.fact851 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact531 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic28 _ _ _ Shared03.fact820 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact532 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic28 _ _ _ Shared03.fact826 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact533 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic41 _ _ _ Shared03.fact237 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact534 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic50 _ _ _ Shared03.fact836 fact533 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition535 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1125 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition536 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1127 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1127
private theorem fact537 : ¬(CompactSpace (sp51)) :=
  have _h1126 : Nonempty TopologyByExample.KhalimskyLine := condition535
  have _h1128 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic33 _ _ _ Shared03.fact231 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact538 : ¬(CompactSpace (sp10)) :=
  propLogic37 _ _ _ fact537 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact539 : LocallyCompactSpace (sp51) :=
  propLogic41 _ _ _ Shared03.fact236 Shared03.fact33 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact540 : LocallyCompactSpace (sp10) :=
  propLogic50 _ _ _ Shared03.fact848 fact539 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact541 : PrespectralSpace (sp51) :=
  propLogic41 _ _ _ Shared03.fact336 Shared03.fact32 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact542 : PrespectralSpace (sp10) :=
  propLogic50 _ _ _ Shared03.fact833 fact541 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact543 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h1141 : Nonempty TopologyByExample.KhalimskyLine := condition535
  have _h1142 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic61 _ _ _ _ _ Shared03.fact37 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact544 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic37 _ _ _ fact543 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact545 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1147 : Nonempty TopologyByExample.KhalimskyLine := condition535
  have _h1148 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic29 _ _ _ Shared03.fact46 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact546 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic37 _ _ _ fact545 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact547 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic28 _ _ _ Shared03.fact864 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact548 : ¬(Finite (sp10)) :=
  propLogic28 _ _ _ Shared03.fact842 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact549 : ¬(Countable (sp51)) :=
  have _h1157 : Nonempty TopologyByExample.KhalimskyLine := condition535
  have _h1158 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic29 _ _ _ Shared03.fact40 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact550 : ¬(Countable (sp10)) :=
  propLogic37 _ _ _ fact549 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact551 : FirstCountableTopology (sp51) :=
  propLogic41 _ _ _ Shared03.fact340 Shared03.fact44 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact552 : FirstCountableTopology (sp10) :=
  propLogic50 _ _ _ Shared03.fact845 fact551 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact553 : SecondCountableTopology (sp51) :=
  propLogic41 _ _ _ Shared03.fact349 Shared03.fact43 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact554 : SecondCountableTopology (sp10) :=
  propLogic50 _ _ _ Shared03.fact852 fact553 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact555 : ¬(BaireSpace (sp10)) :=
  propLogic28 _ _ _ Shared03.fact825 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact556 : T0Space (sp51) :=
  propLogic41 _ _ _ Shared03.fact288 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact557 : T0Space (sp10) :=
  propLogic50 _ _ _ Shared03.fact856 fact556 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact558 : TopologyByExample.TDSpace (sp33) :=
  propLogic35 _ _ _ Shared03.fact352 Shared02.fact584 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact559 : ¬(T1Space (sp33)) :=
  propLogic26 _ _ _ Shared03.fact354 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact560 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic26 _ _ _ Shared03.fact344 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact561 : ¬(T2Space (sp33)) :=
  propLogic26 _ _ _ Shared03.fact355 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact562 : TopologyByExample.DSpace (sp33) :=
  propLogic35 _ _ _ Shared03.fact338 Shared02.fact568 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact563 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic30 _ _ _ Shared02.fact590 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact564 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic30 _ _ _ Shared02.fact582 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact565 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic30 _ _ _ Shared02.fact550 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact566 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic30 _ _ _ Shared02.fact580 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact567 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic30 _ _ _ Shared02.fact553 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact568 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic30 _ _ _ Shared02.fact555 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact569 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic35 _ _ _ Shared03.fact237 Shared02.fact564 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact570 : ¬(CompactSpace (sp33)) :=
  propLogic26 _ _ _ Shared03.fact231 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact571 : LocallyCompactSpace (sp33) :=
  propLogic35 _ _ _ Shared03.fact236 Shared02.fact576 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact572 : PrespectralSpace (sp33) :=
  propLogic35 _ _ _ Shared03.fact336 Shared02.fact561 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact573 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic30 _ _ _ Shared02.fact557 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact574 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic26 _ _ _ Shared03.fact269 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact575 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic26 _ _ _ Shared03.fact343 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact576 : ¬(Finite (sp33)) :=
  propLogic26 _ _ _ Shared03.fact339 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact577 : ¬(Countable (sp33)) :=
  propLogic30 _ _ _ Shared02.fact566 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact578 : FirstCountableTopology (sp33) :=
  propLogic35 _ _ _ Shared03.fact340 Shared02.fact573 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact579 : SecondCountableTopology (sp33) :=
  propLogic35 _ _ _ Shared03.fact349 Shared02.fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact580 : ¬(BaireSpace (sp33)) :=
  propLogic30 _ _ _ Shared02.fact554 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact581 : T0Space (sp33) :=
  propLogic35 _ _ _ Shared03.fact288 Shared02.fact586 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact582 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact583 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1226 : Nonempty TopologyByExample.KirchSpace := condition162
  propLogic13 _ _ fact160 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact584 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic58 _ _ _ fact582 fact583 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact585 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic3 _ _ _ fact126 fact584 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact586 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ _ fact127 fact585 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact587 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic45 _ _ _ fact125 fact151 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact588 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact587 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact589 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact588 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact590 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact589 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact591 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic25 _ _ _ fact137 fact588 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact592 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact593 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic120 _ _ _ _ fact592 fact125 fact151 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact594 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact593 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact595 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact588 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact596 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic13 _ _ fact594 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact597 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic121 _ _ _ fact160 fact583 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact598 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic3 _ _ _ fact165 fact597 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact599 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic19 _ _ _ fact156 fact592 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact600 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic26 _ _ _ Shared03.fact195 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact601 : ¬(T1Space (sp14)) :=
  propLogic26 _ _ _ Shared03.fact857 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact602 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic26 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact603 : ¬(T2Space (sp14)) :=
  propLogic26 _ _ _ Shared03.fact1059 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact604 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic30 _ _ _ Shared02.fact611 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact605 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic30 _ _ _ fact604 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact606 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic30 _ _ _ Shared02.fact624 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact607 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic30 _ _ _ fact606 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact608 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic30 _ _ _ Shared02.fact619 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact609 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic30 _ _ _ fact608 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact610 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic26 _ _ _ Shared03.fact208 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact611 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic30 _ _ _ Shared02.fact616 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact612 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic30 _ _ _ fact611 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact613 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic30 _ _ _ Shared02.fact594 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact614 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic30 _ _ _ fact613 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact615 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic30 _ _ _ Shared02.fact596 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact616 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic30 _ _ _ fact615 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact617 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic35 _ _ _ Shared03.fact237 Shared02.fact607 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact618 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic35 _ _ _ Shared03.fact155 fact617 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact619 : ¬(CompactSpace (sp41)) :=
  propLogic26 _ _ _ Shared03.fact231 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact620 : ¬(CompactSpace (sp14)) :=
  propLogic30 _ _ _ fact619 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact621 : LocallyCompactSpace (sp41) :=
  propLogic35 _ _ _ Shared03.fact236 Shared02.fact615 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact622 : LocallyCompactSpace (sp14) :=
  propLogic35 _ _ _ Shared03.fact154 fact621 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact623 : PrespectralSpace (sp41) :=
  propLogic35 _ _ _ Shared03.fact336 Shared02.fact603 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact624 : PrespectralSpace (sp14) :=
  propLogic35 _ _ _ Shared03.fact687 fact623 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact625 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic35 _ _ _ Shared03.fact222 Shared02.fact599 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact626 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic35 _ _ _ Shared03.fact221 fact625 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact627 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic26 _ _ _ Shared03.fact269 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact628 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic30 _ _ _ fact627 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact629 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic26 _ _ _ Shared03.fact1063 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact630 : ¬(Finite (sp14)) :=
  propLogic26 _ _ _ Shared03.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact631 : Countable (sp41) :=
  propLogic35 _ _ _ Shared03.fact245 Shared02.fact609 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact632 : Countable (sp14) :=
  propLogic35 _ _ _ Shared03.fact162 fact631 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact633 : FirstCountableTopology (sp41) :=
  propLogic35 _ _ _ Shared03.fact340 Shared02.fact614 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact634 : FirstCountableTopology (sp14) :=
  propLogic35 _ _ _ Shared03.fact703 fact633 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact635 : SecondCountableTopology (sp41) :=
  propLogic35 _ _ _ Shared03.fact349 Shared02.fact618 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact636 : SecondCountableTopology (sp14) :=
  propLogic35 _ _ _ Shared03.fact702 fact635 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact637 : ¬(BaireSpace (sp41)) :=
  propLogic30 _ _ _ Shared02.fact595 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact638 : ¬(BaireSpace (sp14)) :=
  propLogic30 _ _ _ fact637 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact639 : T0Space (sp41) :=
  propLogic35 _ _ _ Shared03.fact288 Shared02.fact623 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact640 : T0Space (sp14) :=
  propLogic35 _ _ _ Shared03.fact199 fact639 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact641 : TopologyByExample.TDSpace (sp41) :=
  propLogic35 _ _ _ Shared03.fact352 Shared02.fact622 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact642 : ¬(T1Space (sp41)) :=
  propLogic26 _ _ _ Shared03.fact354 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact643 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic26 _ _ _ Shared03.fact344 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact644 : ¬(T2Space (sp41)) :=
  propLogic26 _ _ _ Shared03.fact355 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact645 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic30 _ _ _ Shared02.fact593 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact646 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic26 _ _ _ Shared03.fact343 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact647 : ¬(Finite (sp41)) :=
  propLogic26 _ _ _ Shared03.fact339 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact648 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic30 _ _ _ Shared03.fact854 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact649 : ¬(T1Space (sp38)) :=
  propLogic26 _ _ _ Shared03.fact354 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact650 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic26 _ _ _ Shared03.fact344 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact651 : ¬(T2Space (sp38)) :=
  propLogic26 _ _ _ Shared03.fact355 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact652 : TopologyByExample.DSpace (sp38) :=
  propLogic35 _ _ _ Shared03.fact338 Shared03.fact838 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact653 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic30 _ _ _ Shared03.fact861 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact654 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic30 _ _ _ Shared03.fact853 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact655 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic30 _ _ _ Shared03.fact813 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact656 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic30 _ _ _ Shared03.fact851 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact657 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic30 _ _ _ Shared03.fact820 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact658 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic30 _ _ _ Shared03.fact826 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact659 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic35 _ _ _ Shared03.fact237 Shared03.fact836 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact660 : ¬(CompactSpace (sp38)) :=
  propLogic26 _ _ _ Shared03.fact231 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact661 : LocallyCompactSpace (sp38) :=
  propLogic35 _ _ _ Shared03.fact236 Shared03.fact848 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact662 : PrespectralSpace (sp38) :=
  propLogic35 _ _ _ Shared03.fact336 Shared03.fact833 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact663 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic35 _ _ _ Shared03.fact222 Shared03.fact829 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact664 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic26 _ _ _ Shared03.fact269 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact665 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic26 _ _ _ Shared03.fact343 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact666 : ¬(Finite (sp38)) :=
  propLogic26 _ _ _ Shared03.fact339 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact667 : Countable (sp38) :=
  propLogic35 _ _ _ Shared03.fact245 Shared03.fact837 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact668 : FirstCountableTopology (sp38) :=
  propLogic35 _ _ _ Shared03.fact340 Shared03.fact845 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact669 : SecondCountableTopology (sp38) :=
  propLogic35 _ _ _ Shared03.fact349 Shared03.fact852 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact670 : ¬(BaireSpace (sp38)) :=
  propLogic30 _ _ _ Shared03.fact825 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact671 : T0Space (sp38) :=
  propLogic35 _ _ _ Shared03.fact288 Shared03.fact856 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact672 : TopologyByExample.TDSpace (sp67) :=
  propLogic34 _ _ _ Shared03.fact352 Shared03.fact849 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact673 : ¬(T1Space (sp67)) :=
  propLogic33 _ _ _ Shared03.fact354 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact674 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact846 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact675 : ¬(T2Space (sp67)) :=
  propLogic29 _ _ _ Shared03.fact859 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact676 : TopologyByExample.DSpace (sp67) :=
  propLogic34 _ _ _ Shared03.fact338 Shared03.fact815 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact677 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact816 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact678 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact817 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact679 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic29 _ _ _ Shared03.fact811 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact680 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact850 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact681 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact819 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact682 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact818 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact683 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic34 _ _ _ Shared03.fact237 Shared03.fact835 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact684 : ¬(CompactSpace (sp67)) :=
  propLogic33 _ _ _ Shared03.fact231 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact685 : LocallyCompactSpace (sp67) :=
  propLogic34 _ _ _ Shared03.fact236 Shared03.fact834 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact686 : PrespectralSpace (sp67) :=
  propLogic34 _ _ _ Shared03.fact336 Shared03.fact832 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact687 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic34 _ _ _ Shared03.fact222 Shared02.fact110 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact688 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic33 _ _ _ Shared03.fact269 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact689 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact863 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact690 : ¬(Finite (sp67)) :=
  propLogic29 _ _ _ Shared03.fact841 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact691 : Countable (sp67) :=
  propLogic34 _ _ _ Shared03.fact245 Shared03.fact821 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact692 : FirstCountableTopology (sp67) :=
  propLogic34 _ _ _ Shared03.fact340 Shared03.fact844 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact693 : SecondCountableTopology (sp67) :=
  propLogic34 _ _ _ Shared03.fact349 Shared03.fact843 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact694 : ¬(BaireSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact824 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact695 : T0Space (sp67) :=
  propLogic34 _ _ _ Shared03.fact288 Shared03.fact855 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact696 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact195 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact697 : ¬(T1Space (sp28)) :=
  propLogic26 _ _ _ Shared03.fact857 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact698 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact699 : ¬(T2Space (sp28)) :=
  propLogic26 _ _ _ Shared03.fact1059 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact700 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic30 _ _ _ Shared01.fact870 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact701 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic30 _ _ _ Shared01.fact906 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact702 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic30 _ _ _ Shared01.fact892 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact703 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic26 _ _ _ Shared03.fact208 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact704 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic35 _ _ _ Shared02.fact260 Shared01.fact888 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact705 : TopologyByExample.BSpace (sp59) :=
  propLogic50 _ _ _ Shared03.fact332 Shared03.fact751 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact706 : TopologyByExample.BSpace (sp28) :=
  propLogic35 _ _ _ Shared03.fact152 fact705 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact707 : TopologyByExample.CSpace (sp59) :=
  propLogic50 _ _ _ Shared03.fact335 Shared03.fact757 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact708 : TopologyByExample.CSpace (sp28) :=
  propLogic35 _ _ _ Shared03.fact153 fact707 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact709 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic35 _ _ _ Shared03.fact155 Shared01.fact869 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact710 : ¬(CompactSpace (sp28)) :=
  propLogic30 _ _ _ Shared01.fact862 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact711 : LocallyCompactSpace (sp28) :=
  propLogic35 _ _ _ Shared03.fact154 Shared01.fact881 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact712 : PrespectralSpace (sp28) :=
  propLogic35 _ _ _ Shared03.fact687 Shared01.fact866 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact713 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic50 _ _ _ Shared03.fact222 Shared01.fact287 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact714 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic35 _ _ _ Shared03.fact221 fact713 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact715 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic30 _ _ _ Shared01.fact883 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact716 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact1063 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact717 : ¬(Finite (sp28)) :=
  propLogic26 _ _ _ Shared03.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact718 : Countable (sp59) :=
  propLogic50 _ _ _ Shared03.fact245 Shared03.fact246 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact719 : Countable (sp28) :=
  propLogic35 _ _ _ Shared03.fact162 fact718 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact720 : FirstCountableTopology (sp28) :=
  propLogic35 _ _ _ Shared03.fact703 Shared01.fact874 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact721 : SecondCountableTopology (sp28) :=
  propLogic35 _ _ _ Shared03.fact702 Shared01.fact891 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact722 : ¬(BaireSpace (sp28)) :=
  propLogic30 _ _ _ Shared01.fact858 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact723 : T0Space (sp28) :=
  propLogic35 _ _ _ Shared03.fact199 Shared01.fact895 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact724 : TopologyByExample.TDSpace (sp59) :=
  propLogic50 _ _ _ Shared03.fact352 Shared03.fact793 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact725 : AlexandrovDiscrete (sp59) :=
  propLogic50 _ _ _ Shared03.fact235 Shared03.fact238 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact726 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic31 _ _ fact648 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition727 : Nonempty (sp38) := by
  have h1512 : Nonempty TopologyByExample.KhalimskyLine := condition535
  let : Nonempty TopologyByExample.KhalimskyLine := h1512
  have h1511 : Nonempty (sp38) := inferInstance
  exact h1511
private theorem fact728 : ¬(T1Space (sp17)) :=
  have _h1513 : Nonempty (sp38) := condition727
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact729 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h1516 : Nonempty (sp38) := condition727
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact730 : ¬(T2Space (sp17)) :=
  have _h1519 : Nonempty (sp38) := condition727
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact731 : TopologyByExample.DSpace (sp17) :=
  propLogic36 _ _ fact652 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact732 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic31 _ _ fact653 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact733 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic31 _ _ fact654 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact734 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic31 _ _ fact655 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact735 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic31 _ _ fact656 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact736 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic31 _ _ fact657 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact737 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic31 _ _ fact658 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact738 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic36 _ _ fact659 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact739 : CompactSpace (sp17) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact740 : LocallyCompactSpace (sp17) :=
  propLogic36 _ _ fact661 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact741 : PrespectralSpace (sp17) :=
  propLogic36 _ _ fact662 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact742 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic36 _ _ fact663 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact743 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic31 _ _ fact664 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact744 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h1548 : Nonempty (sp38) := condition727
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact745 : ¬(Finite (sp17)) :=
  propLogic31 _ _ fact666 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact746 : Countable (sp17) :=
  propLogic36 _ _ fact667 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact747 : FirstCountableTopology (sp17) :=
  propLogic36 _ _ fact668 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact748 : SecondCountableTopology (sp17) :=
  propLogic36 _ _ fact669 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact749 : ¬(BaireSpace (sp17)) :=
  propLogic31 _ _ fact670 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact750 : T0Space (sp17) :=
  propLogic36 _ _ fact671 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact751 : TopologyByExample.TDSpace (sp45) :=
  propLogic36 _ _ fact672 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition752 : Nonempty (sp67) := by
  have h1566 : Nonempty TopologyByExample.KhalimskyLine := condition535
  let : Nonempty TopologyByExample.KhalimskyLine := h1566
  have h1565 : Nonempty (sp67) := inferInstance
  exact h1565
private theorem fact753 : ¬(T1Space (sp45)) :=
  have _h1567 : Nonempty (sp67) := condition752
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact754 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1570 : Nonempty (sp67) := condition752
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact755 : ¬(T2Space (sp45)) :=
  have _h1573 : Nonempty (sp67) := condition752
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact756 : TopologyByExample.DSpace (sp45) :=
  propLogic36 _ _ fact676 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact757 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic31 _ _ fact677 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact758 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic31 _ _ fact678 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact759 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic31 _ _ fact679 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact760 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic31 _ _ fact680 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact761 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic31 _ _ fact681 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact762 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic31 _ _ fact682 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact763 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic36 _ _ fact683 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact764 : CompactSpace (sp45) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact765 : LocallyCompactSpace (sp45) :=
  propLogic36 _ _ fact685 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact766 : PrespectralSpace (sp45) :=
  propLogic36 _ _ fact686 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact767 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic36 _ _ fact687 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact768 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic31 _ _ fact688 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact769 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1602 : Nonempty (sp67) := condition752
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact770 : ¬(Finite (sp45)) :=
  propLogic31 _ _ fact690 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact771 : Countable (sp45) :=
  propLogic36 _ _ fact691 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact772 : FirstCountableTopology (sp45) :=
  propLogic36 _ _ fact692 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact773 : SecondCountableTopology (sp45) :=
  propLogic36 _ _ fact693 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact774 : ¬(BaireSpace (sp45)) :=
  propLogic31 _ _ fact694 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact775 : T0Space (sp45) :=
  propLogic36 _ _ fact695 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact776 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic31 _ _ fact696 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition777 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1620 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1620
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition778 : Nonempty (sp28) := by
  have h1621 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  let : Nonempty TopologyByExample.NatTopScottSpace := h1621
  have h1619 : Nonempty (sp28) := inferInstance
  exact h1619
private theorem fact779 : ¬(T1Space (sp9)) :=
  have _h1622 : Nonempty (sp28) := condition778
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact780 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h1625 : Nonempty (sp28) := condition778
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact781 : ¬(T2Space (sp9)) :=
  have _h1628 : Nonempty (sp28) := condition778
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact782 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic31 _ _ fact700 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact783 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic31 _ _ fact701 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact784 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic31 _ _ fact702 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact785 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic31 _ _ fact703 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact786 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic36 _ _ fact704 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact787 : TopologyByExample.BSpace (sp9) :=
  propLogic36 _ _ fact706 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact788 : TopologyByExample.CSpace (sp9) :=
  propLogic36 _ _ fact708 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact789 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic36 _ _ fact709 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact790 : CompactSpace (sp9) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact791 : LocallyCompactSpace (sp9) :=
  propLogic36 _ _ fact711 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact792 : PrespectralSpace (sp9) :=
  propLogic36 _ _ fact712 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact793 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic36 _ _ fact714 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact794 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic31 _ _ fact715 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact795 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1657 : Nonempty (sp28) := condition778
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact796 : ¬(Finite (sp9)) :=
  propLogic31 _ _ fact717 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact797 : Countable (sp9) :=
  propLogic36 _ _ fact719 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact798 : FirstCountableTopology (sp9) :=
  propLogic36 _ _ fact720 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact799 : SecondCountableTopology (sp9) :=
  propLogic36 _ _ fact721 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact800 : ¬(BaireSpace (sp9)) :=
  propLogic31 _ _ fact722 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact801 : T0Space (sp9) :=
  propLogic36 _ _ fact723 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact802 : TopologyByExample.TDSpace (sp32) :=
  propLogic36 _ _ fact724 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition803 : Nonempty (sp59) := by
  have h1675 : Nonempty TopologyByExample.KhalimskyLine := condition535
  let : Nonempty TopologyByExample.KhalimskyLine := h1675
  have h1674 : Nonempty (sp59) := inferInstance
  exact h1674
private theorem fact804 : ¬(T1Space (sp32)) :=
  have _h1676 : Nonempty (sp59) := condition803
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact805 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h1679 : Nonempty (sp59) := condition803
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact806 : ¬(T2Space (sp32)) :=
  have _h1682 : Nonempty (sp59) := condition803
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact807 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic31 _ _ Shared01.fact870 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact808 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic31 _ _ Shared01.fact906 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact809 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic31 _ _ Shared01.fact892 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact810 : AlexandrovDiscrete (sp32) :=
  propLogic36 _ _ fact725 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact811 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic36 _ _ Shared01.fact888 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact812 : TopologyByExample.BSpace (sp32) :=
  propLogic36 _ _ fact705 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact813 : TopologyByExample.CSpace (sp32) :=
  propLogic36 _ _ fact707 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact814 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic36 _ _ Shared01.fact869 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact815 : CompactSpace (sp32) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact816 : LocallyCompactSpace (sp32) :=
  propLogic36 _ _ Shared01.fact881 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact817 : PrespectralSpace (sp32) :=
  propLogic36 _ _ Shared01.fact866 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact818 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic36 _ _ fact713 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact819 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic31 _ _ Shared01.fact883 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact820 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h1711 : Nonempty (sp59) := condition803
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact821 : ¬(Finite (sp32)) :=
  propLogic31 _ _ Shared01.fact872 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact822 : Countable (sp32) :=
  propLogic36 _ _ fact718 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact823 : FirstCountableTopology (sp32) :=
  propLogic36 _ _ Shared01.fact874 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact824 : SecondCountableTopology (sp32) :=
  propLogic36 _ _ Shared01.fact891 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact825 : ¬(BaireSpace (sp32)) :=
  propLogic31 _ _ Shared01.fact858 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact826 : T0Space (sp32) :=
  propLogic36 _ _ Shared01.fact895 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact827 : TopologyByExample.TDSpace (sp5) :=
  propLogic36 _ _ Shared01.fact929 («conditional_rule.closed-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition828 : Nonempty (sp69) := by
  have h1729 : Nonempty (sp69) := inferInstance
  exact h1729
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition829 : Nonempty (sp23) := by
  have h1730 : Nonempty (sp69) := condition828
  let : Nonempty (sp69) := h1730
  have h1728 : Nonempty (sp23) := inferInstance
  exact h1728
private theorem fact830 : ¬(T1Space (sp5)) :=
  have _h1731 : Nonempty (sp23) := condition829
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact831 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1734 : Nonempty (sp23) := condition829
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact832 : ¬(T2Space (sp5)) :=
  have _h1737 : Nonempty (sp23) := condition829
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact833 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic31 _ _ Shared01.fact922 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact834 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic31 _ _ fact32 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact835 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic31 _ _ fact34 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact836 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic27 _ _ fact37 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact837 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic39 _ _ _ fact39 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact838 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic31 _ _ fact50 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact839 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic31 _ _ fact52 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact840 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic36 _ _ Shared01.fact919 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact841 : ¬(CompactSpace (sp5)) :=
  propLogic31 _ _ fact54 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact842 : LocallyCompactSpace (sp5) :=
  propLogic36 _ _ fact56 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact843 : ¬(PrespectralSpace (sp5)) :=
  propLogic31 _ _ fact57 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact844 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic31 _ _ fact59 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact845 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic31 _ _ fact64 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact846 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1766 : Nonempty (sp23) := condition829
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact847 : ¬(Finite (sp5)) :=
  propLogic31 _ _ fact68 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact848 : ¬(Countable (sp5)) :=
  propLogic31 _ _ fact73 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact849 : ¬(FirstCountableTopology (sp5)) :=
  propLogic31 _ _ fact78 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact850 : ¬(SecondCountableTopology (sp5)) :=
  propLogic31 _ _ fact81 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact851 : BaireSpace (sp5) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact852 : T0Space (sp5) :=
  propLogic36 _ _ Shared01.fact934 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact853 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic31 _ _ Shared01.fact1189 («conditional_rule.closed-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition854 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1784 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1784
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition855 : Nonempty (sp19) := by
  have h1785 : Nonempty TopologyByExample.SpecRealSpace := condition854
  let : Nonempty TopologyByExample.SpecRealSpace := h1785
  have h1783 : Nonempty (sp19) := inferInstance
  exact h1783
private theorem fact856 : ¬(T1Space (sp4)) :=
  have _h1786 : Nonempty (sp19) := condition855
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp19)))
private theorem fact857 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1789 : Nonempty (sp19) := condition855
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp19)))
private theorem fact858 : ¬(T2Space (sp4)) :=
  have _h1792 : Nonempty (sp19) := condition855
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp19)))
private theorem fact859 : TopologyByExample.DSpace (sp4) :=
  propLogic36 _ _ Shared01.fact1188 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact860 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic31 _ _ fact90 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact861 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic31 _ _ fact92 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact862 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic27 _ _ fact94 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact863 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic39 _ _ _ fact96 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact864 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic31 _ _ fact98 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact865 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic31 _ _ fact100 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact866 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic36 _ _ Shared01.fact1184 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact867 : ¬(CompactSpace (sp4)) :=
  propLogic31 _ _ fact102 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact868 : LocallyCompactSpace (sp4) :=
  propLogic36 _ _ fact104 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact869 : ¬(PrespectralSpace (sp4)) :=
  propLogic31 _ _ fact106 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact870 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic31 _ _ fact108 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact871 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic31 _ _ fact110 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact872 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1821 : Nonempty (sp19) := condition855
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact873 : ¬(Finite (sp4)) :=
  propLogic31 _ _ fact114 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact874 : ¬(Countable (sp4)) :=
  propLogic31 _ _ fact116 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact875 : ¬(FirstCountableTopology (sp4)) :=
  propLogic31 _ _ fact118 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact876 : ¬(SecondCountableTopology (sp4)) :=
  propLogic31 _ _ fact120 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact877 : BaireSpace (sp4) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact878 : T0Space (sp4) :=
  propLogic36 _ _ Shared01.fact1191 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact879 : ¬(TopologyByExample.TDSpace (sp53)) :=
  have _h1836 : Nonempty (sp70) := condition25
  have _h1837 : Nonempty TopologyByExample.SpecRealSpace := condition854
  propLogic37 _ _ _ Shared03.fact916 («conditional_rule.product-t-d» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact880 : ¬(T1Space (sp53)) :=
  have _h1840 : Nonempty (sp70) := condition25
  have _h1841 : Nonempty TopologyByExample.SpecRealSpace := condition854
  propLogic37 _ _ _ Shared03.fact920 («conditional_rule.product-t1» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact881 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h1844 : Nonempty (sp70) := condition25
  have _h1845 : Nonempty TopologyByExample.SpecRealSpace := condition854
  propLogic53 _ _ _ Shared03.fact378 («conditional_rule.product-kc-space-factors» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact882 : ¬(T2Space (sp53)) :=
  have _h1848 : Nonempty (sp70) := condition25
  have _h1849 : Nonempty TopologyByExample.SpecRealSpace := condition854
  propLogic28 _ _ _ Shared03.fact382 («conditional_rule.product-t2» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact883 : TopologyByExample.DSpace (sp53) :=
  propLogic6 _ _ _ Shared03.fact375 Shared03.fact902 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact884 : TopologyByExample.SoberSpace (sp53) :=
  propLogic6 _ _ _ Shared03.fact380 Shared03.fact881 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact885 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic0 _ _ fact884 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp53)))
private theorem fact886 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h1858 : Nonempty (sp70) := condition25
  have _h1859 : Nonempty TopologyByExample.SpecRealSpace := condition854
  propLogic28 _ _ _ Shared03.fact359 («conditional_rule.product-alexandrov» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact887 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h1862 : Nonempty (sp70) := condition25
  have _h1863 : Nonempty TopologyByExample.SpecRealSpace := condition854
  propLogic38 _ _ _ _ _ Shared03.fact379 («conditional_rule.product-scott-transfers» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact888 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h1866 : Nonempty (sp70) := condition25
  have _h1867 : Nonempty TopologyByExample.SpecRealSpace := condition854
  propLogic28 _ _ _ Shared03.fact358 («conditional_rule.product-b-space» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact889 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h1870 : Nonempty (sp70) := condition25
  have _h1871 : Nonempty TopologyByExample.SpecRealSpace := condition854
  propLogic28 _ _ _ Shared03.fact364 («conditional_rule.product-c-space» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact890 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic6 _ _ _ Shared03.fact372 Shared03.fact895 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact891 : ¬(CompactSpace (sp53)) :=
  have _h1876 : Nonempty (sp70) := condition25
  have _h1877 : Nonempty TopologyByExample.SpecRealSpace := condition854
  propLogic28 _ _ _ Shared03.fact368 («conditional_rule.product-compact» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact892 : LocallyCompactSpace (sp53) :=
  propLogic6 _ _ _ Shared03.fact371 Shared03.fact880 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact893 : ¬(PrespectralSpace (sp53)) :=
  have _h1882 : Nonempty (sp70) := condition25
  have _h1883 : Nonempty TopologyByExample.SpecRealSpace := condition854
  propLogic28 _ _ _ Shared03.fact357 («conditional_rule.product-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact894 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h1886 : Nonempty (sp70) := condition25
  have _h1887 : Nonempty TopologyByExample.SpecRealSpace := condition854
  propLogic52 _ _ _ _ _ Shared03.fact365 («conditional_rule.product-coherent-transfers» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact895 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h1890 : Nonempty (sp70) := condition25
  have _h1891 : Nonempty TopologyByExample.SpecRealSpace := condition854
  propLogic28 _ _ _ Shared03.fact376 («conditional_rule.product-noetherian» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact896 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h1894 : Nonempty (sp70) := condition25
  have _h1895 : Nonempty TopologyByExample.SpecRealSpace := condition854
  propLogic28 _ _ _ Shared03.fact383 («conditional_rule.product-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact897 : ¬(Finite (sp53)) :=
  have _h1898 : Nonempty (sp70) := condition25
  have _h1899 : Nonempty TopologyByExample.SpecRealSpace := condition854
  propLogic28 _ _ _ Shared03.fact377 («conditional_rule.product-finite» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact898 : ¬(Countable (sp53)) :=
  have _h1902 : Nonempty (sp70) := condition25
  have _h1903 : Nonempty TopologyByExample.SpecRealSpace := condition854
  propLogic28 _ _ _ Shared03.fact374 («conditional_rule.product-countable» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact899 : ¬(FirstCountableTopology (sp53)) :=
  have _h1906 : Nonempty (sp70) := condition25
  propLogic12 _ _ Shared03.fact1169 («conditional_rule.product-first-countable-second-factor» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact900 : ¬(SecondCountableTopology (sp53)) :=
  have _h1909 : Nonempty (sp70) := condition25
  propLogic12 _ _ Shared03.fact1176 («conditional_rule.product-second-countable-second-factor» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact901 : BaireSpace (sp53) :=
  have _h1912 : Nonempty (sp70) := condition25
  have _h1913 : Nonempty TopologyByExample.SpecRealSpace := condition854
  propLogic55 _ _ _ _ _ _ _ Shared03.fact361 Shared03.fact880 Shared03.fact882 («conditional_rule.product-baire-transfers» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact902 : T0Space (sp53) :=
  propLogic6 _ _ _ Shared03.fact381 Shared03.fact901 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact903 : TopologyByExample.TDSpace (sp46) :=
  propLogic6 _ _ _ Shared02.fact237 Shared03.fact495 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition904 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1921 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1921
private theorem fact905 : ¬(T1Space (sp46)) :=
  have _h1920 : Nonempty (sp69) := condition828
  have _h1922 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic37 _ _ _ Shared03.fact496 («conditional_rule.product-t1» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact906 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1925 : Nonempty (sp69) := condition828
  have _h1926 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic84 _ _ _ Shared03.fact490 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact907 : ¬(T2Space (sp46)) :=
  have _h1929 : Nonempty (sp69) := condition828
  have _h1930 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic37 _ _ _ Shared03.fact497 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact908 : TopologyByExample.DSpace (sp69) :=
  propLogic1 _ _ Shared02.fact236 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp69)))
private theorem fact909 : TopologyByExample.DSpace (sp46) :=
  propLogic6 _ _ _ fact908 Shared03.fact487 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact910 : TopologyByExample.SoberSpace (sp69) :=
  propLogic80 _ _ _ _ _ _ _ _ _ _ Shared03.fact682 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact911 : TopologyByExample.SoberSpace (sp46) :=
  propLogic6 _ _ _ fact910 Shared03.fact493 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact912 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic0 _ _ fact911 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp46)))
private theorem fact913 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h1943 : Nonempty (sp69) := condition828
  have _h1944 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ fact36 («conditional_rule.product-alexandrov» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact914 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h1947 : Nonempty (sp69) := condition828
  have _h1948 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic38 _ _ _ _ _ fact38 («conditional_rule.product-scott-transfers» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact915 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h1951 : Nonempty (sp69) := condition828
  have _h1952 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ fact49 («conditional_rule.product-b-space» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact916 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h1955 : Nonempty (sp69) := condition828
  have _h1956 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ fact51 («conditional_rule.product-c-space» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact917 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic6 _ _ _ Shared02.fact234 Shared03.fact485 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact918 : CompactSpace (sp46) :=
  propLogic6 _ _ _ Shared02.fact227 Shared03.fact482 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact919 : LocallyCompactSpace (sp46) :=
  propLogic6 _ _ _ Shared02.fact233 Shared03.fact484 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact920 : ¬(PrespectralSpace (sp46)) :=
  have _h1965 : Nonempty (sp69) := condition828
  have _h1966 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ fact48 («conditional_rule.product-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact921 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  have _h1969 : Nonempty (sp69) := condition828
  have _h1970 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic32 _ _ _ _ _ Shared03.fact481 («conditional_rule.product-coherent-transfers» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact922 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  have _h1973 : Nonempty (sp69) := condition828
  have _h1974 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ fact63 («conditional_rule.product-noetherian» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact923 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1977 : Nonempty (sp69) := condition828
  have _h1978 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ fact47 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact924 : ¬(Finite (sp46)) :=
  have _h1981 : Nonempty (sp69) := condition828
  have _h1982 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ fact67 («conditional_rule.product-finite» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact925 : ¬(Countable (sp46)) :=
  have _h1985 : Nonempty (sp69) := condition828
  have _h1986 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ fact72 («conditional_rule.product-countable» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact926 : ¬(FirstCountableTopology (sp46)) :=
  have _h1989 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic12 _ _ fact77 («conditional_rule.product-first-countable-first-factor» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact927 : ¬(SecondCountableTopology (sp46)) :=
  have _h1992 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic12 _ _ fact80 («conditional_rule.product-second-countable-first-factor» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact928 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ _ Shared03.fact682 Shared03.fact685 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
private theorem fact929 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ _ fact928 Shared03.fact685 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact930 : BaireSpace (sp69) :=
  propLogic21 _ _ fact929 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact931 : BaireSpace (sp46) :=
  have _h2001 : Nonempty (sp69) := condition828
  have _h2002 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic55 _ _ _ _ _ _ _ fact930 Shared03.fact484 Shared03.fact499 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact932 : T0Space (sp46) :=
  propLogic6 _ _ _ Shared02.fact239 Shared03.fact494 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact933 : TopologyByExample.TDSpace (sp58) :=
  propLogic36 _ _ Shared02.fact237 («conditional_rule.open-extension-t-d» (X := (sp69)))
private theorem fact934 : ¬(T1Space (sp58)) :=
  have _h2009 : Nonempty (sp69) := condition828
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact935 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h2012 : Nonempty (sp69) := condition828
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact936 : ¬(T2Space (sp58)) :=
  have _h2015 : Nonempty (sp69) := condition828
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact937 : TopologyByExample.DSpace (sp58) :=
  propLogic36 _ _ fact908 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact938 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic82 _ _ _ _ _ _ _ _ _ _ Shared03.fact682 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact939 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic36 _ _ fact938 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact940 : TopologyByExample.SoberSpace (sp58) :=
  propLogic36 _ _ fact910 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact941 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic31 _ _ fact36 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact942 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic31 _ _ fact38 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact943 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic31 _ _ fact49 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact944 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic31 _ _ fact51 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact945 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic36 _ _ Shared02.fact234 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact946 : CompactSpace (sp58) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact947 : LocallyCompactSpace (sp58) :=
  propLogic36 _ _ Shared02.fact233 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact948 : ¬(PrespectralSpace (sp58)) :=
  propLogic31 _ _ fact48 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact949 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic76 _ _ _ _ _ _ _ _ _ _ Shared03.fact682 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact950 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic36 _ _ fact949 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact951 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic31 _ _ fact63 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact952 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h2048 : Nonempty (sp69) := condition828
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact953 : ¬(Finite (sp58)) :=
  propLogic31 _ _ fact67 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact954 : ¬(Countable (sp58)) :=
  propLogic31 _ _ fact72 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact955 : ¬(FirstCountableTopology (sp58)) :=
  propLogic31 _ _ fact77 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact956 : ¬(SecondCountableTopology (sp58)) :=
  propLogic31 _ _ fact80 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact957 : BaireSpace (sp58) :=
  propLogic36 _ _ fact930 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact958 : T0Space (sp58) :=
  propLogic36 _ _ Shared02.fact239 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact959 : T2Space (sp69) :=
  propLogic107 _ _ _ Shared03.fact682 Shared03.fact685 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact960 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic31 _ _ fact167 («conditional_rule.closed-extension-t-d» (X := (sp27)))
private theorem fact961 : ¬(T1Space (sp7)) :=
  have _h2067 : Nonempty (sp27) := condition266
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp27)))
private theorem fact962 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2070 : Nonempty (sp27) := condition266
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp27)))
private theorem fact963 : ¬(T2Space (sp7)) :=
  have _h2073 : Nonempty (sp27) := condition266
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp27)))
private theorem fact964 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic31 _ _ fact171 («conditional_rule.closed-extension-d-space» (X := (sp27)))
private theorem fact965 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic31 _ _ fact172 («conditional_rule.closed-extension-well-filtered» (X := (sp27)))
private theorem fact966 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic31 _ _ fact173 («conditional_rule.closed-extension-sober» (X := (sp27)))
private theorem fact967 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic27 _ _ fact174 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp27)))
private theorem fact968 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic39 _ _ _ fact175 («conditional_rule.closed-extension-scott» (X := (sp27)))
private theorem fact969 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic31 _ _ fact176 («conditional_rule.closed-extension-b-space» (X := (sp27)))
private theorem fact970 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic31 _ _ fact177 («conditional_rule.closed-extension-c-space» (X := (sp27)))
private theorem fact971 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic36 _ _ fact178 («conditional_rule.closed-extension-core-compact» (X := (sp27)))
private theorem fact972 : ¬(CompactSpace (sp7)) :=
  propLogic31 _ _ fact179 («conditional_rule.closed-extension-compact» (X := (sp27)))
private theorem fact973 : LocallyCompactSpace (sp7) :=
  propLogic36 _ _ fact180 («conditional_rule.closed-extension-locally-compact» (X := (sp27)))
private theorem fact974 : ¬(PrespectralSpace (sp7)) :=
  propLogic31 _ _ fact181 («conditional_rule.closed-extension-compact-open-basis» (X := (sp27)))
private theorem fact975 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic31 _ _ fact182 («conditional_rule.closed-extension-coherent» (X := (sp27)))
private theorem fact976 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic31 _ _ fact183 («conditional_rule.closed-extension-noetherian» (X := (sp27)))
private theorem fact977 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2102 : Nonempty (sp27) := condition266
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact978 : ¬(Finite (sp7)) :=
  propLogic31 _ _ fact185 («conditional_rule.closed-extension-finite» (X := (sp27)))
private theorem fact979 : ¬(Countable (sp7)) :=
  propLogic31 _ _ fact186 («conditional_rule.closed-extension-countable» (X := (sp27)))
private theorem fact980 : FirstCountableTopology (sp7) :=
  propLogic36 _ _ fact187 («conditional_rule.closed-extension-first-countable» (X := (sp27)))
private theorem fact981 : ¬(SecondCountableTopology (sp7)) :=
  propLogic31 _ _ fact188 («conditional_rule.closed-extension-second-countable» (X := (sp27)))
private theorem fact982 : BaireSpace (sp7) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp27)))
private theorem fact983 : T0Space (sp7) :=
  propLogic36 _ _ fact190 («conditional_rule.closed-extension-t0» (X := (sp27)))
private theorem fact984 : TopologyByExample.TDSpace (sp16) :=
  propLogic36 _ _ fact240 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition985 : Nonempty (sp40) := by
  have h2120 : Nonempty TopologyByExample.LongRay := condition265
  let : Nonempty TopologyByExample.LongRay := h2120
  have h2119 : Nonempty (sp40) := inferInstance
  exact h2119
private theorem fact986 : ¬(T1Space (sp16)) :=
  have _h2121 : Nonempty (sp40) := condition985
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact987 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h2124 : Nonempty (sp40) := condition985
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact988 : ¬(T2Space (sp16)) :=
  have _h2127 : Nonempty (sp40) := condition985
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact989 : TopologyByExample.DSpace (sp16) :=
  propLogic36 _ _ fact244 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact990 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic31 _ _ fact245 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact991 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic31 _ _ fact246 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact992 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic27 _ _ fact247 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact993 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic39 _ _ _ fact248 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact994 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic31 _ _ fact249 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact995 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic31 _ _ fact250 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact996 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic36 _ _ fact251 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact997 : ¬(CompactSpace (sp16)) :=
  propLogic31 _ _ fact252 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact998 : LocallyCompactSpace (sp16) :=
  propLogic36 _ _ fact253 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact999 : ¬(PrespectralSpace (sp16)) :=
  propLogic31 _ _ fact254 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1000 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic31 _ _ fact255 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1001 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic31 _ _ fact256 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1002 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h2156 : Nonempty (sp40) := condition985
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1003 : ¬(Finite (sp16)) :=
  propLogic31 _ _ fact258 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1004 : ¬(Countable (sp16)) :=
  propLogic31 _ _ fact259 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1005 : FirstCountableTopology (sp16) :=
  propLogic36 _ _ fact260 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1006 : ¬(SecondCountableTopology (sp16)) :=
  propLogic31 _ _ fact261 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1007 : BaireSpace (sp16) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1008 : T0Space (sp16) :=
  propLogic36 _ _ fact263 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1009 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic29 _ _ _ Shared00.fact886 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1010 : ¬(T1Space (sp35)) :=
  propLogic29 _ _ _ Shared00.fact890 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1011 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic29 _ _ _ Shared00.fact877 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1012 : ¬(T2Space (sp35)) :=
  propLogic29 _ _ _ Shared00.fact892 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1013 : TopologyByExample.DSpace (sp35) :=
  propLogic34 _ _ _ fact219 Shared00.fact869 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1014 : TopologyByExample.WellFilteredSpace TopologyByExample.LongRay :=
  propLogic0 _ _ Shared03.fact391 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1015 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic34 _ _ _ fact1014 Shared00.fact893 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1016 : TopologyByExample.SoberSpace TopologyByExample.LongRay :=
  propLogic1 _ _ Shared03.fact385 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1017 : TopologyByExample.SoberSpace (sp35) :=
  propLogic34 _ _ _ fact1016 Shared00.fact885 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1018 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic33 _ _ _ Shared03.fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1019 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic33 _ _ _ Shared03.fact412 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1020 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic33 _ _ _ Shared03.fact397 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1021 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic33 _ _ _ Shared03.fact399 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1022 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic34 _ _ _ Shared03.fact405 Shared00.fact862 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1023 : ¬(CompactSpace (sp35)) :=
  propLogic33 _ _ _ Shared03.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1024 : LocallyCompactSpace (sp35) :=
  propLogic34 _ _ _ Shared03.fact404 Shared00.fact878 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1025 : ¬(PrespectralSpace (sp35)) :=
  propLogic33 _ _ _ Shared03.fact396 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1026 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic29 _ _ _ Shared00.fact854 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1027 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic33 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1028 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic33 _ _ _ Shared03.fact395 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1029 : ¬(Finite (sp35)) :=
  propLogic33 _ _ _ Shared03.fact409 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1030 : ¬(Countable (sp35)) :=
  propLogic33 _ _ _ Shared03.fact408 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1031 : FirstCountableTopology (sp35) :=
  propLogic34 _ _ _ Shared03.fact410 Shared00.fact875 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1032 : ¬(SecondCountableTopology (sp35)) :=
  propLogic33 _ _ _ Shared03.fact413 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1033 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
private theorem fact1034 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1033 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1035 : BaireSpace TopologyByExample.LongRay :=
  propLogic6 _ _ _ fact1034 Shared03.fact403 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1036 : BaireSpace (sp35) :=
  propLogic34 _ _ _ fact1035 Shared00.fact847 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1037 : T0Space (sp35) :=
  propLogic34 _ _ _ Shared03.fact414 Shared00.fact888 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1038 : TopologyByExample.TDSpace (sp54) :=
  propLogic6 _ _ _ Shared03.fact398 Shared03.fact495 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1039 : ¬(T1Space (sp54)) :=
  have _h2229 : Nonempty TopologyByExample.LongRay := condition265
  have _h2230 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic37 _ _ _ Shared03.fact496 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1040 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2233 : Nonempty TopologyByExample.LongRay := condition265
  have _h2234 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic84 _ _ _ Shared03.fact490 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1041 : ¬(T2Space (sp54)) :=
  have _h2237 : Nonempty TopologyByExample.LongRay := condition265
  have _h2238 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic37 _ _ _ Shared03.fact497 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1042 : TopologyByExample.DSpace (sp54) :=
  propLogic6 _ _ _ fact219 Shared03.fact487 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1043 : TopologyByExample.SoberSpace (sp54) :=
  propLogic6 _ _ _ fact1016 Shared03.fact493 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1044 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic0 _ _ fact1043 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact1045 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h2247 : Nonempty TopologyByExample.LongRay := condition265
  have _h2248 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ Shared03.fact390 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1046 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h2251 : Nonempty TopologyByExample.LongRay := condition265
  have _h2252 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic38 _ _ _ _ _ Shared03.fact412 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1047 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h2255 : Nonempty TopologyByExample.LongRay := condition265
  have _h2256 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ Shared03.fact397 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1048 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h2259 : Nonempty TopologyByExample.LongRay := condition265
  have _h2260 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ Shared03.fact399 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1049 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic6 _ _ _ Shared03.fact405 Shared03.fact485 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1050 : ¬(CompactSpace (sp54)) :=
  have _h2265 : Nonempty TopologyByExample.LongRay := condition265
  have _h2266 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ Shared03.fact401 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1051 : LocallyCompactSpace (sp54) :=
  propLogic6 _ _ _ Shared03.fact404 Shared03.fact484 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1052 : ¬(PrespectralSpace (sp54)) :=
  have _h2271 : Nonempty TopologyByExample.LongRay := condition265
  have _h2272 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ Shared03.fact396 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1053 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h2275 : Nonempty TopologyByExample.LongRay := condition265
  have _h2276 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic32 _ _ _ _ _ Shared03.fact481 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1054 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h2279 : Nonempty TopologyByExample.LongRay := condition265
  have _h2280 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ Shared03.fact411 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1055 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2283 : Nonempty TopologyByExample.LongRay := condition265
  have _h2284 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ Shared03.fact395 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1056 : ¬(Finite (sp54)) :=
  have _h2287 : Nonempty TopologyByExample.LongRay := condition265
  have _h2288 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ Shared03.fact409 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1057 : ¬(Countable (sp54)) :=
  have _h2291 : Nonempty TopologyByExample.LongRay := condition265
  have _h2292 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic28 _ _ _ Shared03.fact408 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1058 : FirstCountableTopology (sp54) :=
  propLogic6 _ _ _ Shared03.fact410 Shared03.fact489 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1059 : ¬(SecondCountableTopology (sp54)) :=
  have _h2297 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic12 _ _ Shared03.fact413 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1060 : BaireSpace (sp54) :=
  have _h2300 : Nonempty TopologyByExample.LongRay := condition265
  have _h2301 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition904
  propLogic55 _ _ _ _ _ _ _ fact1035 Shared03.fact484 Shared03.fact499 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1061 : T0Space (sp54) :=
  propLogic6 _ _ _ Shared03.fact414 Shared03.fact494 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1062 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic14 _ _ fact264 («conditional_rule.closed-extension-t-d» (X := (sp8)))
private theorem fact1063 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic14 _ _ fact270 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1064 : ¬(T1Space (sp0)) :=
  propLogic13 _ _ fact1063 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp0)))
private theorem fact1065 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic14 _ _ fact281 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1066 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic13 _ _ fact1065 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1067 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp8)))
private theorem fact1068 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  have _h2320 : Nonempty (sp27) := condition266
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp27)))
private theorem fact1069 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic12 _ _ fact1068 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp8)))
private theorem fact1070 : ¬(T2Space (sp0)) :=
  propLogic24 _ _ _ fact1067 fact1069 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1071 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic14 _ _ fact271 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1072 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic14 _ _ fact272 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1073 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic12 _ _ fact273 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1074 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic97 _ _ _ fact274 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1075 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic14 _ _ fact275 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1076 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic14 _ _ fact276 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1077 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic16 _ _ fact277 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1078 : CompactSpace (sp0) :=
  propLogic16 _ _ fact278 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1079 : LocallyCompactSpace (sp0) :=
  propLogic16 _ _ fact279 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1080 : ¬(PrespectralSpace (sp0)) :=
  propLogic14 _ _ fact280 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1081 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic14 _ _ fact282 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1082 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic24 _ _ _ fact1079 fact1080 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp0)))
private theorem fact1083 : ¬(Finite (sp0)) :=
  propLogic14 _ _ fact284 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1084 : ¬(Countable (sp0)) :=
  propLogic14 _ _ fact285 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1085 : FirstCountableTopology (sp0) :=
  propLogic16 _ _ fact286 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1086 : ¬(SecondCountableTopology (sp0)) :=
  propLogic14 _ _ fact287 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1087 : BaireSpace (sp0) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1088 : T0Space (sp0) :=
  propLogic16 _ _ fact289 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1089 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic31 _ _ fact290 («conditional_rule.closed-extension-t-d» (X := (sp62)))
private theorem fact1090 : ¬(T1Space (sp36)) :=
  have _h2363 : Nonempty (sp62) := condition387
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp62)))
private theorem fact1091 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h2366 : Nonempty (sp62) := condition387
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp62)))
private theorem fact1092 : ¬(T2Space (sp36)) :=
  have _h2369 : Nonempty (sp62) := condition387
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp62)))
private theorem fact1093 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic31 _ _ fact294 («conditional_rule.closed-extension-d-space» (X := (sp62)))
private theorem fact1094 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic31 _ _ fact295 («conditional_rule.closed-extension-well-filtered» (X := (sp62)))
private theorem fact1095 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic31 _ _ fact296 («conditional_rule.closed-extension-sober» (X := (sp62)))
private theorem fact1096 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic27 _ _ fact297 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp62)))
private theorem fact1097 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic39 _ _ _ fact298 («conditional_rule.closed-extension-scott» (X := (sp62)))
private theorem fact1098 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic31 _ _ fact299 («conditional_rule.closed-extension-b-space» (X := (sp62)))
private theorem fact1099 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic31 _ _ fact300 («conditional_rule.closed-extension-c-space» (X := (sp62)))
private theorem fact1100 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic36 _ _ fact301 («conditional_rule.closed-extension-core-compact» (X := (sp62)))
private theorem fact1101 : ¬(CompactSpace (sp36)) :=
  propLogic31 _ _ fact302 («conditional_rule.closed-extension-compact» (X := (sp62)))
private theorem fact1102 : LocallyCompactSpace (sp36) :=
  propLogic36 _ _ fact303 («conditional_rule.closed-extension-locally-compact» (X := (sp62)))
private theorem fact1103 : ¬(PrespectralSpace (sp36)) :=
  propLogic31 _ _ fact304 («conditional_rule.closed-extension-compact-open-basis» (X := (sp62)))
private theorem fact1104 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic36 _ _ fact305 («conditional_rule.closed-extension-coherent» (X := (sp62)))
private theorem fact1105 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic31 _ _ fact306 («conditional_rule.closed-extension-noetherian» (X := (sp62)))
private theorem fact1106 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h2398 : Nonempty (sp62) := condition387
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact1107 : ¬(Finite (sp36)) :=
  propLogic31 _ _ fact308 («conditional_rule.closed-extension-finite» (X := (sp62)))
private theorem fact1108 : ¬(Countable (sp36)) :=
  propLogic31 _ _ fact309 («conditional_rule.closed-extension-countable» (X := (sp62)))
private theorem fact1109 : FirstCountableTopology (sp36) :=
  propLogic36 _ _ fact310 («conditional_rule.closed-extension-first-countable» (X := (sp62)))
private theorem fact1110 : ¬(SecondCountableTopology (sp36)) :=
  propLogic31 _ _ fact311 («conditional_rule.closed-extension-second-countable» (X := (sp62)))
private theorem fact1111 : BaireSpace (sp36) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp62)))
private theorem fact1112 : T0Space (sp36) :=
  propLogic36 _ _ fact313 («conditional_rule.closed-extension-t0» (X := (sp62)))
private theorem fact1113 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic31 _ _ fact314 («conditional_rule.closed-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1114 : Nonempty (sp43) := by
  have h2416 : Nonempty TopologyByExample.LongRay := condition265
  let : Nonempty TopologyByExample.LongRay := h2416
  have h2415 : Nonempty (sp43) := inferInstance
  exact h2415
private theorem fact1115 : ¬(T1Space (sp20)) :=
  have _h2417 : Nonempty (sp43) := condition1114
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact1116 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h2420 : Nonempty (sp43) := condition1114
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact1117 : ¬(T2Space (sp20)) :=
  have _h2423 : Nonempty (sp43) := condition1114
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact1118 : TopologyByExample.DSpace (sp20) :=
  propLogic36 _ _ fact318 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1119 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic31 _ _ fact319 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1120 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic31 _ _ fact320 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1121 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic27 _ _ fact321 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1122 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic39 _ _ _ fact322 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1123 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic31 _ _ fact323 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1124 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic31 _ _ fact324 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1125 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic36 _ _ fact325 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1126 : ¬(CompactSpace (sp20)) :=
  propLogic31 _ _ fact326 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1127 : LocallyCompactSpace (sp20) :=
  propLogic36 _ _ fact327 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1128 : ¬(PrespectralSpace (sp20)) :=
  propLogic31 _ _ fact328 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1129 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic36 _ _ fact329 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1130 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic31 _ _ fact330 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1131 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h2452 : Nonempty (sp43) := condition1114
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact1132 : ¬(Finite (sp20)) :=
  propLogic31 _ _ fact332 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1133 : ¬(Countable (sp20)) :=
  propLogic31 _ _ fact333 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1134 : FirstCountableTopology (sp20) :=
  propLogic36 _ _ fact334 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1135 : ¬(SecondCountableTopology (sp20)) :=
  propLogic31 _ _ fact335 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1136 : BaireSpace (sp20) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1137 : T0Space (sp20) :=
  propLogic36 _ _ fact337 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1138 : TopologyByExample.TDSpace (sp47) :=
  propLogic36 _ _ fact362 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1139 : ¬(T1Space (sp47)) :=
  have _h2469 : Nonempty (sp68) := condition412
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1140 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h2472 : Nonempty (sp68) := condition412
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1141 : ¬(T2Space (sp47)) :=
  have _h2475 : Nonempty (sp68) := condition412
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1142 : TopologyByExample.DSpace (sp47) :=
  propLogic36 _ _ fact366 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1143 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic31 _ _ fact367 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1144 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic31 _ _ fact368 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1145 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic27 _ _ fact369 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1146 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic39 _ _ _ fact370 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1147 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic31 _ _ fact371 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1148 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic31 _ _ fact372 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1149 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic36 _ _ fact373 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1150 : ¬(CompactSpace (sp47)) :=
  propLogic31 _ _ fact374 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1151 : LocallyCompactSpace (sp47) :=
  propLogic36 _ _ fact375 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1152 : ¬(PrespectralSpace (sp47)) :=
  propLogic31 _ _ fact376 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1153 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic36 _ _ fact377 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1154 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic31 _ _ fact378 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1155 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h2504 : Nonempty (sp68) := condition412
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1156 : ¬(Finite (sp47)) :=
  propLogic31 _ _ fact380 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1157 : ¬(Countable (sp47)) :=
  propLogic31 _ _ fact381 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1158 : FirstCountableTopology (sp47) :=
  propLogic36 _ _ fact382 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1159 : ¬(SecondCountableTopology (sp47)) :=
  propLogic31 _ _ fact383 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1160 : BaireSpace (sp47) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1161 : T0Space (sp47) :=
  propLogic36 _ _ fact385 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1162 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic37 _ _ _ Shared03.fact195 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1163 : ¬(T1Space (sp60)) :=
  propLogic37 _ _ _ Shared03.fact857 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1164 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic37 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1165 : ¬(T2Space (sp60)) :=
  propLogic37 _ _ _ Shared03.fact1059 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1166 : TopologyByExample.DSpace (sp60) :=
  propLogic50 _ _ _ fact219 Shared03.fact692 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1167 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic50 _ _ _ fact1014 Shared03.fact694 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1168 : TopologyByExample.SoberSpace (sp60) :=
  propLogic50 _ _ _ fact1016 Shared03.fact693 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1169 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic28 _ _ _ Shared03.fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1170 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact412 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1171 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact397 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1172 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact399 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1173 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic50 _ _ _ Shared03.fact405 Shared03.fact155 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1174 : ¬(CompactSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact401 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1175 : LocallyCompactSpace (sp60) :=
  propLogic50 _ _ _ Shared03.fact404 Shared03.fact154 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1176 : ¬(PrespectralSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact396 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1177 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic50 _ _ _ Shared03.fact400 Shared03.fact221 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1178 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1179 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact395 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1180 : ¬(Finite (sp60)) :=
  propLogic28 _ _ _ Shared03.fact409 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1181 : ¬(Countable (sp60)) :=
  propLogic28 _ _ _ Shared03.fact408 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1182 : FirstCountableTopology (sp60) :=
  propLogic50 _ _ _ Shared03.fact410 Shared03.fact703 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1183 : ¬(SecondCountableTopology (sp60)) :=
  propLogic28 _ _ _ Shared03.fact413 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1184 : BaireSpace (sp60) :=
  propLogic50 _ _ _ fact1035 Shared02.fact249 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1185 : T0Space (sp60) :=
  propLogic50 _ _ _ Shared03.fact414 Shared03.fact199 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1186 : TopologyByExample.TDSpace (sp64) :=
  propLogic16 _ _ Shared03.fact398 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1187 : ¬(T1Space (sp64)) :=
  have _h2569 : Nonempty TopologyByExample.LongRay := condition265
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1188 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2572 : Nonempty TopologyByExample.LongRay := condition265
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1189 : ¬(T2Space (sp64)) :=
  have _h2575 : Nonempty TopologyByExample.LongRay := condition265
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1190 : TopologyByExample.DSpace (sp64) :=
  propLogic16 _ _ fact219 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1191 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic16 _ _ fact1014 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1192 : TopologyByExample.SoberSpace (sp64) :=
  propLogic16 _ _ fact1016 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1193 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic12 _ _ Shared03.fact390 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1194 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic97 _ _ _ Shared03.fact412 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1195 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic14 _ _ Shared03.fact397 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1196 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic14 _ _ Shared03.fact399 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1197 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic16 _ _ Shared03.fact405 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1198 : ¬(CompactSpace (sp64)) :=
  propLogic14 _ _ Shared03.fact401 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1199 : LocallyCompactSpace (sp64) :=
  propLogic16 _ _ Shared03.fact404 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1200 : ¬(PrespectralSpace (sp64)) :=
  propLogic14 _ _ Shared03.fact396 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1201 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic16 _ _ Shared03.fact400 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1202 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic14 _ _ Shared03.fact411 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1203 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2604 : Nonempty TopologyByExample.LongRay := condition265
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1204 : ¬(Finite (sp64)) :=
  propLogic14 _ _ Shared03.fact409 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1205 : ¬(Countable (sp64)) :=
  propLogic14 _ _ Shared03.fact408 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1206 : FirstCountableTopology (sp64) :=
  propLogic16 _ _ Shared03.fact410 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1207 : ¬(SecondCountableTopology (sp64)) :=
  propLogic14 _ _ Shared03.fact413 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1208 : BaireSpace (sp64) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1209 : T0Space (sp64) :=
  propLogic16 _ _ Shared03.fact414 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1210 : TopologyByExample.TDSpace (sp66) :=
  propLogic36 _ _ Shared03.fact398 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1211 : ¬(T1Space (sp66)) :=
  have _h2621 : Nonempty TopologyByExample.LongRay := condition265
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1212 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h2624 : Nonempty TopologyByExample.LongRay := condition265
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1213 : ¬(T2Space (sp66)) :=
  have _h2627 : Nonempty TopologyByExample.LongRay := condition265
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1214 : TopologyByExample.DSpace (sp66) :=
  propLogic36 _ _ fact219 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1215 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic36 _ _ fact1014 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1216 : TopologyByExample.SoberSpace (sp66) :=
  propLogic36 _ _ fact1016 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1217 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic31 _ _ Shared03.fact390 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1218 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic31 _ _ Shared03.fact412 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1219 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic31 _ _ Shared03.fact397 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1220 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic31 _ _ Shared03.fact399 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1221 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic36 _ _ Shared03.fact405 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1222 : CompactSpace (sp66) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1223 : LocallyCompactSpace (sp66) :=
  propLogic36 _ _ Shared03.fact404 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1224 : ¬(PrespectralSpace (sp66)) :=
  propLogic31 _ _ Shared03.fact396 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1225 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic36 _ _ Shared03.fact400 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1226 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic31 _ _ Shared03.fact411 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1227 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h2656 : Nonempty TopologyByExample.LongRay := condition265
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1228 : ¬(Finite (sp66)) :=
  propLogic31 _ _ Shared03.fact409 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1229 : ¬(Countable (sp66)) :=
  propLogic31 _ _ Shared03.fact408 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1230 : FirstCountableTopology (sp66) :=
  propLogic36 _ _ Shared03.fact410 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1231 : ¬(SecondCountableTopology (sp66)) :=
  propLogic31 _ _ Shared03.fact413 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1232 : BaireSpace (sp66) :=
  propLogic36 _ _ fact1035 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1233 : T0Space (sp66) :=
  propLogic36 _ _ Shared03.fact414 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1234 : TopologyByExample.TDSpace (sp56) :=
  propLogic41 _ _ _ Shared00.fact384 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1235 : T1Space (sp56) :=
  propLogic41 _ _ _ Shared00.fact379 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1236 : Nonempty TopologyByExample.MetricFan := by
  have h2675 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h2675
private theorem fact1237 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2676 : Nonempty TopologyByExample.MetricFan := condition1236
  have _h2677 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic62 _ _ _ Shared03.fact45 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1238 : ¬(T2Space (sp56)) :=
  have _h2680 : Nonempty TopologyByExample.MetricFan := condition1236
  have _h2681 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic29 _ _ _ Shared03.fact50 («conditional_rule.product-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1239 : TopologyByExample.DSpace (sp56) :=
  propLogic41 _ _ _ Shared00.fact380 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1240 : TopologyByExample.SoberSpace (sp56) :=
  propLogic41 _ _ _ Shared00.fact376 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1241 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic0 _ _ fact1240 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp56)))
private theorem fact1242 : ¬(AlexandrovDiscrete (sp56)) :=
  have _h2690 : Nonempty TopologyByExample.MetricFan := condition1236
  have _h2691 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic29 _ _ _ Shared03.fact29 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1243 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  have _h2694 : Nonempty TopologyByExample.MetricFan := condition1236
  have _h2695 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic87 _ _ _ _ _ Shared03.fact47 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1244 : ¬(TopologyByExample.BSpace (sp56)) :=
  have _h2698 : Nonempty TopologyByExample.MetricFan := condition1236
  have _h2699 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic29 _ _ _ Shared03.fact31 («conditional_rule.product-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1245 : ¬(TopologyByExample.CSpace (sp56)) :=
  have _h2702 : Nonempty TopologyByExample.MetricFan := condition1236
  have _h2703 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic29 _ _ _ Shared03.fact30 («conditional_rule.product-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1246 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  have _h2706 : Nonempty TopologyByExample.MetricFan := condition1236
  have _h2707 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic33 _ _ _ Shared00.fact377 («conditional_rule.product-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1247 : ¬(CompactSpace (sp56)) :=
  have _h2710 : Nonempty TopologyByExample.MetricFan := condition1236
  have _h2711 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic33 _ _ _ Shared00.fact374 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1248 : ¬(LocallyCompactSpace (sp56)) :=
  have _h2714 : Nonempty TopologyByExample.MetricFan := condition1236
  have _h2715 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic99 _ _ _ Shared00.fact362 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1249 : ¬(PrespectralSpace (sp56)) :=
  have _h2718 : Nonempty TopologyByExample.MetricFan := condition1236
  have _h2719 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic33 _ _ _ Shared00.fact375 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1250 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  have _h2722 : Nonempty TopologyByExample.MetricFan := condition1236
  have _h2723 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic61 _ _ _ _ _ Shared03.fact37 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1251 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  have _h2726 : Nonempty TopologyByExample.MetricFan := condition1236
  have _h2727 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic29 _ _ _ Shared03.fact46 («conditional_rule.product-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1252 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2730 : Nonempty TopologyByExample.MetricFan := condition1236
  have _h2731 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic29 _ _ _ Shared03.fact27 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1253 : ¬(Finite (sp56)) :=
  have _h2734 : Nonempty TopologyByExample.MetricFan := condition1236
  have _h2735 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic29 _ _ _ Shared03.fact42 («conditional_rule.product-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1254 : ¬(Countable (sp56)) :=
  have _h2738 : Nonempty TopologyByExample.MetricFan := condition1236
  have _h2739 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic29 _ _ _ Shared03.fact40 («conditional_rule.product-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1255 : FirstCountableTopology (sp56) :=
  propLogic41 _ _ _ Shared00.fact382 Shared03.fact44 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1256 : SecondCountableTopology (sp56) :=
  propLogic41 _ _ _ Shared00.fact386 Shared03.fact43 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1257 : BaireSpace (sp56) :=
  have _h2746 : Nonempty TopologyByExample.MetricFan := condition1236
  have _h2747 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic64 _ _ _ _ _ _ _ Shared00.fact368 Shared03.fact33 Shared03.fact35 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1258 : T0Space (sp56) :=
  propLogic41 _ _ _ Shared00.fact387 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1259 : TopologyByExample.TDSpace (sp29) :=
  propLogic36 _ _ fact1234 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1260 : Nonempty (sp56) := by
  have h2755 : Nonempty TopologyByExample.MetricFan := condition1236
  let : Nonempty TopologyByExample.MetricFan := h2755
  have h2756 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2756
  have h2754 : Nonempty (sp56) := inferInstance
  exact h2754
private theorem fact1261 : ¬(T1Space (sp29)) :=
  have _h2757 : Nonempty (sp56) := condition1260
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact1262 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h2760 : Nonempty (sp56) := condition1260
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact1263 : ¬(T2Space (sp29)) :=
  have _h2763 : Nonempty (sp56) := condition1260
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact1264 : TopologyByExample.DSpace (sp29) :=
  propLogic36 _ _ fact1239 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact1265 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic36 _ _ fact1241 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact1266 : TopologyByExample.SoberSpace (sp29) :=
  propLogic36 _ _ fact1240 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact1267 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic31 _ _ fact1242 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact1268 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic31 _ _ fact1243 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact1269 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic31 _ _ fact1244 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact1270 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic31 _ _ fact1245 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact1271 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic31 _ _ fact1246 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact1272 : CompactSpace (sp29) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact1273 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic31 _ _ fact1248 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact1274 : ¬(PrespectralSpace (sp29)) :=
  propLogic31 _ _ fact1249 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact1275 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic31 _ _ fact1250 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact1276 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic31 _ _ fact1251 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact1277 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h2792 : Nonempty (sp56) := condition1260
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1278 : ¬(Finite (sp29)) :=
  propLogic31 _ _ fact1253 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact1279 : ¬(Countable (sp29)) :=
  propLogic31 _ _ fact1254 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact1280 : FirstCountableTopology (sp29) :=
  propLogic36 _ _ fact1255 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact1281 : SecondCountableTopology (sp29) :=
  propLogic36 _ _ fact1256 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact1282 : BaireSpace (sp29) :=
  propLogic36 _ _ fact1257 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact1283 : T0Space (sp29) :=
  propLogic36 _ _ fact1258 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact1284 : TopologyByExample.TDSpace (sp26) :=
  propLogic36 _ _ Shared01.fact928 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1285 : Nonempty (sp52) := by
  have h2810 : Nonempty (sp70) := condition25
  let : Nonempty (sp70) := h2810
  have h2811 : Nonempty TopologyByExample.NatUpperSpace := condition26
  let : Nonempty TopologyByExample.NatUpperSpace := h2811
  have h2809 : Nonempty (sp52) := inferInstance
  exact h2809
private theorem fact1286 : ¬(T1Space (sp26)) :=
  have _h2812 : Nonempty (sp52) := condition1285
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1287 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h2815 : Nonempty (sp52) := condition1285
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1288 : ¬(T2Space (sp26)) :=
  have _h2818 : Nonempty (sp52) := condition1285
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1289 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic31 _ _ Shared01.fact921 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1290 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic31 _ _ fact31 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1291 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic31 _ _ fact33 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1292 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic27 _ _ fact436 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1293 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic39 _ _ _ fact437 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1294 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic31 _ _ fact438 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1295 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic31 _ _ fact439 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1296 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic36 _ _ Shared01.fact918 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1297 : ¬(CompactSpace (sp26)) :=
  propLogic31 _ _ fact53 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1298 : LocallyCompactSpace (sp26) :=
  propLogic36 _ _ fact55 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1299 : ¬(PrespectralSpace (sp26)) :=
  propLogic31 _ _ fact440 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1300 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic31 _ _ fact58 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1301 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic31 _ _ fact441 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1302 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h2847 : Nonempty (sp52) := condition1285
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1303 : ¬(Finite (sp26)) :=
  propLogic31 _ _ fact443 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1304 : ¬(Countable (sp26)) :=
  propLogic31 _ _ fact444 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1305 : FirstCountableTopology (sp26) :=
  propLogic36 _ _ fact446 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1306 : SecondCountableTopology (sp26) :=
  propLogic36 _ _ fact448 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1307 : BaireSpace (sp26) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1308 : T0Space (sp26) :=
  propLogic36 _ _ Shared01.fact933 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1309 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic31 _ _ fact449 («conditional_rule.closed-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1310 : Nonempty (sp31) := by
  have h2865 : Nonempty (sp70) := condition25
  let : Nonempty (sp70) := h2865
  have h2864 : Nonempty (sp31) := inferInstance
  exact h2864
private theorem fact1311 : ¬(T1Space (sp11)) :=
  have _h2866 : Nonempty (sp31) := condition1310
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1312 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2869 : Nonempty (sp31) := condition1310
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1313 : ¬(T2Space (sp11)) :=
  have _h2872 : Nonempty (sp31) := condition1310
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1314 : TopologyByExample.DSpace (sp11) :=
  propLogic36 _ _ fact453 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1315 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic31 _ _ fact454 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1316 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic31 _ _ fact455 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1317 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic27 _ _ fact456 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1318 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic39 _ _ _ fact457 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1319 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic31 _ _ fact458 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1320 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic31 _ _ fact459 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1321 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic36 _ _ fact460 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1322 : ¬(CompactSpace (sp11)) :=
  propLogic31 _ _ fact461 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1323 : LocallyCompactSpace (sp11) :=
  propLogic36 _ _ fact462 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1324 : ¬(PrespectralSpace (sp11)) :=
  propLogic31 _ _ fact463 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1325 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic31 _ _ fact464 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1326 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic31 _ _ fact465 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1327 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2901 : Nonempty (sp31) := condition1310
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1328 : ¬(Finite (sp11)) :=
  propLogic31 _ _ fact467 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1329 : ¬(Countable (sp11)) :=
  propLogic31 _ _ fact468 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1330 : FirstCountableTopology (sp11) :=
  propLogic36 _ _ fact469 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1331 : SecondCountableTopology (sp11) :=
  propLogic36 _ _ fact470 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1332 : BaireSpace (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1333 : T0Space (sp11) :=
  propLogic36 _ _ fact472 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1334 : ¬(TopologyByExample.TDSpace (sp50)) :=
  have _h2916 : Nonempty (sp70) := condition25
  have _h2917 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  propLogic37 _ _ _ Shared03.fact195 («conditional_rule.product-t-d» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1335 : ¬(T1Space (sp50)) :=
  have _h2920 : Nonempty (sp70) := condition25
  have _h2921 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  propLogic37 _ _ _ Shared03.fact857 («conditional_rule.product-t1» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1336 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h2924 : Nonempty (sp70) := condition25
  have _h2925 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  propLogic53 _ _ _ Shared03.fact378 («conditional_rule.product-kc-space-factors» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1337 : ¬(T2Space (sp50)) :=
  have _h2928 : Nonempty (sp70) := condition25
  have _h2929 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  propLogic28 _ _ _ Shared03.fact382 («conditional_rule.product-t2» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1338 : TopologyByExample.DSpace (sp50) :=
  propLogic6 _ _ _ Shared03.fact375 Shared03.fact692 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1339 : TopologyByExample.SoberSpace (sp50) :=
  propLogic6 _ _ _ Shared03.fact380 Shared03.fact693 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1340 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic0 _ _ fact1339 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact1341 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h2938 : Nonempty (sp70) := condition25
  have _h2939 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  propLogic28 _ _ _ Shared03.fact359 («conditional_rule.product-alexandrov» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1342 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h2942 : Nonempty (sp70) := condition25
  have _h2943 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  propLogic38 _ _ _ _ _ Shared03.fact379 («conditional_rule.product-scott-transfers» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1343 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h2946 : Nonempty (sp70) := condition25
  have _h2947 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  propLogic28 _ _ _ Shared03.fact358 («conditional_rule.product-b-space» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1344 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h2950 : Nonempty (sp70) := condition25
  have _h2951 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  propLogic28 _ _ _ Shared03.fact364 («conditional_rule.product-c-space» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1345 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic6 _ _ _ Shared03.fact372 Shared03.fact155 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1346 : ¬(CompactSpace (sp50)) :=
  have _h2956 : Nonempty (sp70) := condition25
  have _h2957 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  propLogic28 _ _ _ Shared03.fact368 («conditional_rule.product-compact» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1347 : LocallyCompactSpace (sp50) :=
  propLogic6 _ _ _ Shared03.fact371 Shared03.fact154 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1348 : ¬(PrespectralSpace (sp50)) :=
  have _h2962 : Nonempty (sp70) := condition25
  have _h2963 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  propLogic28 _ _ _ Shared03.fact357 («conditional_rule.product-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1349 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h2966 : Nonempty (sp70) := condition25
  have _h2967 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  propLogic52 _ _ _ _ _ Shared03.fact365 («conditional_rule.product-coherent-transfers» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1350 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h2970 : Nonempty (sp70) := condition25
  have _h2971 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  propLogic28 _ _ _ Shared03.fact376 («conditional_rule.product-noetherian» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1351 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h2974 : Nonempty (sp70) := condition25
  have _h2975 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  propLogic28 _ _ _ Shared03.fact383 («conditional_rule.product-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1352 : ¬(Finite (sp50)) :=
  have _h2978 : Nonempty (sp70) := condition25
  have _h2979 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  propLogic28 _ _ _ Shared03.fact377 («conditional_rule.product-finite» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1353 : ¬(Countable (sp50)) :=
  have _h2982 : Nonempty (sp70) := condition25
  have _h2983 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  propLogic28 _ _ _ Shared03.fact374 («conditional_rule.product-countable» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1354 : FirstCountableTopology (sp50) :=
  propLogic6 _ _ _ fact445 Shared03.fact703 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1355 : SecondCountableTopology (sp50) :=
  propLogic6 _ _ _ fact447 Shared03.fact702 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1356 : BaireSpace (sp50) :=
  have _h2990 : Nonempty (sp70) := condition25
  have _h2991 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  propLogic55 _ _ _ _ _ _ _ Shared03.fact361 Shared03.fact154 Shared03.fact694 («conditional_rule.product-baire-transfers» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1357 : T0Space (sp50) :=
  propLogic6 _ _ _ Shared03.fact381 Shared03.fact199 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1358 : TopologyByExample.TDSpace (sp55) :=
  propLogic16 _ _ Shared03.fact363 («conditional_rule.closed-extension-t-d» (X := (sp70)))
private theorem fact1359 : ¬(T1Space (sp55)) :=
  have _h2998 : Nonempty (sp70) := condition25
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact1360 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h3001 : Nonempty (sp70) := condition25
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact1361 : ¬(T2Space (sp55)) :=
  have _h3004 : Nonempty (sp70) := condition25
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact1362 : TopologyByExample.DSpace (sp55) :=
  propLogic16 _ _ Shared03.fact375 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact1363 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic16 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact1364 : TopologyByExample.SoberSpace (sp55) :=
  propLogic16 _ _ Shared03.fact380 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact1365 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic12 _ _ Shared03.fact359 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact1366 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic97 _ _ _ Shared03.fact379 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact1367 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic14 _ _ Shared03.fact358 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact1368 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic14 _ _ Shared03.fact364 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact1369 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic16 _ _ Shared03.fact372 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact1370 : ¬(CompactSpace (sp55)) :=
  propLogic14 _ _ Shared03.fact368 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact1371 : LocallyCompactSpace (sp55) :=
  propLogic16 _ _ Shared03.fact371 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact1372 : ¬(PrespectralSpace (sp55)) :=
  propLogic14 _ _ Shared03.fact357 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact1373 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic14 _ _ Shared03.fact365 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact1374 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic14 _ _ Shared03.fact376 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact1375 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h3033 : Nonempty (sp70) := condition25
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1376 : ¬(Finite (sp55)) :=
  propLogic14 _ _ Shared03.fact377 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact1377 : ¬(Countable (sp55)) :=
  propLogic14 _ _ Shared03.fact374 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact1378 : FirstCountableTopology (sp55) :=
  propLogic16 _ _ fact445 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact1379 : SecondCountableTopology (sp55) :=
  propLogic16 _ _ fact447 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact1380 : BaireSpace (sp55) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact1381 : T0Space (sp55) :=
  propLogic16 _ _ Shared03.fact381 («conditional_rule.closed-extension-t0» (X := (sp70)))
private theorem fact1382 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic31 _ _ fact521 («conditional_rule.closed-extension-t-d» (X := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1383 : Nonempty (CofiniteTopology ℕ) := by
  have h3053 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3053
  have h3052 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3053
    exact (inferInstance))
  exact h3052
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1384 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3054 : Nonempty (CofiniteTopology ℕ) := condition1383
  let : Nonempty (CofiniteTopology ℕ) := h3054
  have h3055 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  let : Nonempty TopologyByExample.NatTopScottSpace := h3055
  have h3051 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3051
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1385 : Nonempty (sp10) := by
  have h3056 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1384
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3056
  have h3050 : Nonempty (sp10) := inferInstance
  exact h3050
private theorem fact1386 : ¬(T1Space (sp1)) :=
  have _h3057 : Nonempty (sp10) := condition1385
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp10)))
private theorem fact1387 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3060 : Nonempty (sp10) := condition1385
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp10)))
private theorem fact1388 : ¬(T2Space (sp1)) :=
  have _h3063 : Nonempty (sp10) := condition1385
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp10)))
private theorem fact1389 : TopologyByExample.DSpace (sp1) :=
  propLogic36 _ _ fact526 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1390 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic31 _ _ fact527 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1391 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic31 _ _ fact528 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1392 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic27 _ _ fact529 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1393 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic39 _ _ _ fact530 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1394 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic31 _ _ fact531 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1395 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic31 _ _ fact532 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1396 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic36 _ _ fact534 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1397 : ¬(CompactSpace (sp1)) :=
  propLogic31 _ _ fact538 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1398 : LocallyCompactSpace (sp1) :=
  propLogic36 _ _ fact540 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1399 : PrespectralSpace (sp1) :=
  propLogic36 _ _ fact542 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1400 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic31 _ _ fact544 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1401 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic31 _ _ fact546 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1402 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3092 : Nonempty (sp10) := condition1385
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp10)))
private theorem fact1403 : ¬(Finite (sp1)) :=
  propLogic31 _ _ fact548 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1404 : ¬(Countable (sp1)) :=
  propLogic31 _ _ fact550 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1405 : FirstCountableTopology (sp1) :=
  propLogic36 _ _ fact552 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1406 : SecondCountableTopology (sp1) :=
  propLogic36 _ _ fact554 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1407 : BaireSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1408 : T0Space (sp1) :=
  propLogic36 _ _ fact557 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1409 : TopologyByExample.TDSpace (sp13) :=
  propLogic36 _ _ fact558 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1410 : Nonempty (sp33) := by
  have h3110 : Nonempty TopologyByExample.KhalimskyLine := condition535
  let : Nonempty TopologyByExample.KhalimskyLine := h3110
  have h3109 : Nonempty (sp33) := inferInstance
  exact h3109
private theorem fact1411 : ¬(T1Space (sp13)) :=
  have _h3111 : Nonempty (sp33) := condition1410
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1412 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h3114 : Nonempty (sp33) := condition1410
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1413 : ¬(T2Space (sp13)) :=
  have _h3117 : Nonempty (sp33) := condition1410
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1414 : TopologyByExample.DSpace (sp13) :=
  propLogic36 _ _ fact562 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1415 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic31 _ _ fact563 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1416 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic31 _ _ fact564 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1417 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic27 _ _ fact565 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1418 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic39 _ _ _ fact566 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1419 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic31 _ _ fact567 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1420 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic31 _ _ fact568 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1421 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic36 _ _ fact569 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1422 : ¬(CompactSpace (sp13)) :=
  propLogic31 _ _ fact570 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1423 : LocallyCompactSpace (sp13) :=
  propLogic36 _ _ fact571 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1424 : PrespectralSpace (sp13) :=
  propLogic36 _ _ fact572 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1425 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic31 _ _ fact573 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1426 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic31 _ _ fact574 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1427 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h3146 : Nonempty (sp33) := condition1410
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1428 : ¬(Finite (sp13)) :=
  propLogic31 _ _ fact576 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1429 : ¬(Countable (sp13)) :=
  propLogic31 _ _ fact577 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1430 : FirstCountableTopology (sp13) :=
  propLogic36 _ _ fact578 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1431 : SecondCountableTopology (sp13) :=
  propLogic36 _ _ fact579 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1432 : BaireSpace (sp13) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1433 : T0Space (sp13) :=
  propLogic36 _ _ fact581 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1434 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic26 _ _ _ Shared03.fact195 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1435 : ¬(T1Space (sp24)) :=
  propLogic26 _ _ _ Shared03.fact857 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1436 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic26 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1437 : ¬(T2Space (sp24)) :=
  propLogic26 _ _ _ Shared03.fact1059 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1438 : TopologyByExample.DSpace (sp24) :=
  propLogic35 _ _ _ Shared03.fact692 fact525 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1439 : TopologyByExample.SoberSpace (sp51) :=
  propLogic41 _ _ _ Shared03.fact350 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1440 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic0 _ _ fact1439 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact1441 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic35 _ _ _ Shared03.fact694 fact1440 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1442 : TopologyByExample.SoberSpace (sp24) :=
  propLogic35 _ _ _ Shared03.fact693 fact1439 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1443 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic26 _ _ _ Shared03.fact208 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1444 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h3182 : Nonempty TopologyByExample.KhalimskyLine := condition535
  have _h3183 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic87 _ _ _ _ _ Shared03.fact47 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1445 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic30 _ _ _ fact1444 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1446 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h3188 : Nonempty TopologyByExample.KhalimskyLine := condition535
  have _h3189 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic29 _ _ _ Shared03.fact31 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1447 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic30 _ _ _ fact1446 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1448 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h3194 : Nonempty TopologyByExample.KhalimskyLine := condition535
  have _h3195 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic29 _ _ _ Shared03.fact30 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1449 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic30 _ _ _ fact1448 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1450 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic35 _ _ _ Shared03.fact155 fact533 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1451 : ¬(CompactSpace (sp24)) :=
  propLogic30 _ _ _ fact537 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1452 : LocallyCompactSpace (sp24) :=
  propLogic35 _ _ _ Shared03.fact154 fact539 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1453 : PrespectralSpace (sp24) :=
  propLogic35 _ _ _ Shared03.fact687 fact541 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1454 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic30 _ _ _ fact543 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1455 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic30 _ _ _ fact545 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1456 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic26 _ _ _ Shared03.fact1063 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1457 : ¬(Finite (sp24)) :=
  propLogic26 _ _ _ Shared03.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1458 : ¬(Countable (sp24)) :=
  propLogic30 _ _ _ fact549 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1459 : FirstCountableTopology (sp24) :=
  propLogic35 _ _ _ Shared03.fact703 fact551 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1460 : SecondCountableTopology (sp24) :=
  propLogic35 _ _ _ Shared03.fact702 fact553 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1461 : BaireSpace (sp51) :=
  have _h3222 : Nonempty TopologyByExample.KhalimskyLine := condition535
  have _h3223 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic64 _ _ _ _ _ _ _ Shared03.fact333 Shared03.fact33 Shared03.fact35 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1462 : BaireSpace (sp24) :=
  propLogic35 _ _ _ Shared02.fact249 fact1461 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1463 : T0Space (sp24) :=
  propLogic35 _ _ _ Shared03.fact199 fact556 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1464 : TopologyByExample.TDSpace (sp51) :=
  propLogic41 _ _ _ Shared03.fact352 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1465 : ¬(T1Space (sp51)) :=
  have _h3231 : Nonempty TopologyByExample.KhalimskyLine := condition535
  have _h3232 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic33 _ _ _ Shared03.fact354 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1466 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h3235 : Nonempty TopologyByExample.KhalimskyLine := condition535
  have _h3236 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic62 _ _ _ Shared03.fact45 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1467 : ¬(T2Space (sp51)) :=
  have _h3239 : Nonempty TopologyByExample.KhalimskyLine := condition535
  have _h3240 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic29 _ _ _ Shared03.fact50 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1468 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h3243 : Nonempty TopologyByExample.KhalimskyLine := condition535
  have _h3244 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic29 _ _ _ Shared03.fact29 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1469 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h3247 : Nonempty TopologyByExample.KhalimskyLine := condition535
  have _h3248 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic29 _ _ _ Shared03.fact27 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1470 : ¬(Finite (sp51)) :=
  have _h3251 : Nonempty TopologyByExample.KhalimskyLine := condition535
  have _h3252 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition536
  propLogic29 _ _ _ Shared03.fact42 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1471 : TopologyByExample.TDSpace (sp21) :=
  propLogic35 _ _ _ Shared00.fact384 Shared03.fact734 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1472 : ¬(T1Space (sp21)) :=
  propLogic30 _ _ _ Shared03.fact737 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1473 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic30 _ _ _ Shared03.fact728 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1474 : ¬(T2Space (sp21)) :=
  propLogic30 _ _ _ Shared03.fact739 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1475 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic30 _ _ _ Shared03.fact724 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1476 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic30 _ _ _ Shared03.fact740 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1477 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic30 _ _ _ Shared03.fact732 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1478 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic26 _ _ _ Shared00.fact363 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1479 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic26 _ _ _ Shared00.fact385 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1480 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic26 _ _ _ Shared00.fact366 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1481 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic26 _ _ _ Shared00.fact365 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1482 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic26 _ _ _ Shared00.fact377 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1483 : ¬(CompactSpace (sp21)) :=
  propLogic26 _ _ _ Shared00.fact374 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1484 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic26 _ _ _ Shared00.fact362 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1485 : ¬(PrespectralSpace (sp21)) :=
  propLogic26 _ _ _ Shared00.fact375 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1486 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic30 _ _ _ Shared03.fact718 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1487 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic26 _ _ _ Shared00.fact383 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1488 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic30 _ _ _ Shared03.fact747 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1489 : ¬(Finite (sp21)) :=
  propLogic26 _ _ _ Shared00.fact381 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1490 : Countable (sp21) :=
  propLogic35 _ _ _ Shared00.fact378 Shared03.fact723 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1491 : FirstCountableTopology (sp21) :=
  propLogic35 _ _ _ Shared00.fact382 Shared03.fact726 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1492 : SecondCountableTopology (sp21) :=
  propLogic35 _ _ _ Shared00.fact386 Shared03.fact731 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1493 : BaireSpace (sp21) :=
  propLogic35 _ _ _ Shared00.fact368 Shared03.fact715 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1494 : T0Space (sp21) :=
  propLogic35 _ _ _ Shared00.fact387 Shared03.fact735 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1495 : TopologyByExample.TDSpace (sp65) :=
  propLogic36 _ _ Shared00.fact384 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MetricFan)))
private theorem fact1496 : ¬(T1Space (sp65)) :=
  have _h3305 : Nonempty TopologyByExample.MetricFan := condition1236
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MetricFan)))
private theorem fact1497 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h3308 : Nonempty TopologyByExample.MetricFan := condition1236
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1498 : ¬(T2Space (sp65)) :=
  have _h3311 : Nonempty TopologyByExample.MetricFan := condition1236
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MetricFan)))
private theorem fact1499 : TopologyByExample.DSpace (sp65) :=
  propLogic36 _ _ Shared00.fact380 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1500 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic36 _ _ Shared00.fact388 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MetricFan)))
private theorem fact1501 : TopologyByExample.SoberSpace (sp65) :=
  propLogic36 _ _ Shared00.fact376 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MetricFan)))
private theorem fact1502 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic31 _ _ Shared00.fact363 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MetricFan)))
private theorem fact1503 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic31 _ _ Shared00.fact385 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MetricFan)))
private theorem fact1504 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic31 _ _ Shared00.fact366 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1505 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic31 _ _ Shared00.fact365 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1506 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic31 _ _ Shared00.fact377 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1507 : CompactSpace (sp65) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1508 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic31 _ _ Shared00.fact362 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1509 : ¬(PrespectralSpace (sp65)) :=
  propLogic31 _ _ Shared00.fact375 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MetricFan)))
private theorem fact1510 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic36 _ _ Shared00.fact372 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MetricFan)))
private theorem fact1511 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic31 _ _ Shared00.fact383 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MetricFan)))
private theorem fact1512 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h3340 : Nonempty TopologyByExample.MetricFan := condition1236
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem fact1513 : ¬(Finite (sp65)) :=
  propLogic31 _ _ Shared00.fact381 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MetricFan)))
private theorem fact1514 : Countable (sp65) :=
  propLogic36 _ _ Shared00.fact378 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1515 : FirstCountableTopology (sp65) :=
  propLogic36 _ _ Shared00.fact382 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1516 : SecondCountableTopology (sp65) :=
  propLogic36 _ _ Shared00.fact386 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1517 : BaireSpace (sp65) :=
  propLogic36 _ _ Shared00.fact368 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MetricFan)))
private theorem fact1518 : T0Space (sp65) :=
  propLogic36 _ _ Shared00.fact387 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact1519 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic31 _ _ fact600 («conditional_rule.closed-extension-t-d» (X := (sp14)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1520 : Nonempty (sp14) := by
  have h3358 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  let : Nonempty TopologyByExample.NatTopScottSpace := h3358
  have h3357 : Nonempty (sp14) := inferInstance
  exact h3357
private theorem fact1521 : ¬(T1Space (sp2)) :=
  have _h3359 : Nonempty (sp14) := condition1520
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp14)))
private theorem fact1522 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h3362 : Nonempty (sp14) := condition1520
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp14)))
private theorem fact1523 : ¬(T2Space (sp2)) :=
  have _h3365 : Nonempty (sp14) := condition1520
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp14)))
private theorem fact1524 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic31 _ _ fact605 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1525 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic31 _ _ fact607 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1526 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic31 _ _ fact609 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1527 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic27 _ _ fact610 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1528 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic39 _ _ _ fact612 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1529 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic31 _ _ fact614 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1530 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic31 _ _ fact616 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1531 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic36 _ _ fact618 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1532 : ¬(CompactSpace (sp2)) :=
  propLogic31 _ _ fact620 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1533 : LocallyCompactSpace (sp2) :=
  propLogic36 _ _ fact622 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1534 : PrespectralSpace (sp2) :=
  propLogic36 _ _ fact624 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1535 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic36 _ _ fact626 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1536 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic31 _ _ fact628 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1537 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h3394 : Nonempty (sp14) := condition1520
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact1538 : ¬(Finite (sp2)) :=
  propLogic31 _ _ fact630 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1539 : Countable (sp2) :=
  propLogic36 _ _ fact632 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1540 : FirstCountableTopology (sp2) :=
  propLogic36 _ _ fact634 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1541 : SecondCountableTopology (sp2) :=
  propLogic36 _ _ fact636 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1542 : BaireSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1543 : T0Space (sp2) :=
  propLogic36 _ _ fact640 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1544 : TopologyByExample.TDSpace (sp18) :=
  propLogic36 _ _ fact641 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1545 : Nonempty (sp41) := by
  have h3412 : Nonempty TopologyByExample.KhalimskyLine := condition535
  let : Nonempty TopologyByExample.KhalimskyLine := h3412
  have h3411 : Nonempty (sp41) := inferInstance
  exact h3411
private theorem fact1546 : ¬(T1Space (sp18)) :=
  have _h3413 : Nonempty (sp41) := condition1545
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1547 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h3416 : Nonempty (sp41) := condition1545
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1548 : ¬(T2Space (sp18)) :=
  have _h3419 : Nonempty (sp41) := condition1545
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1549 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic31 _ _ fact604 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1550 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic31 _ _ fact606 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1551 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic31 _ _ fact608 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1552 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic27 _ _ fact645 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1553 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic39 _ _ _ fact611 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1554 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic31 _ _ fact613 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1555 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic31 _ _ fact615 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1556 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic36 _ _ fact617 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1557 : ¬(CompactSpace (sp18)) :=
  propLogic31 _ _ fact619 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1558 : LocallyCompactSpace (sp18) :=
  propLogic36 _ _ fact621 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1559 : PrespectralSpace (sp18) :=
  propLogic36 _ _ fact623 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1560 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic36 _ _ fact625 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1561 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic31 _ _ fact627 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1562 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h3448 : Nonempty (sp41) := condition1545
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1563 : ¬(Finite (sp18)) :=
  propLogic31 _ _ fact647 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1564 : Countable (sp18) :=
  propLogic36 _ _ fact631 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1565 : FirstCountableTopology (sp18) :=
  propLogic36 _ _ fact633 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1566 : SecondCountableTopology (sp18) :=
  propLogic36 _ _ fact635 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1567 : BaireSpace (sp18) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1568 : T0Space (sp18) :=
  propLogic36 _ _ fact639 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1569 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic31 _ _ fact648 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1570 : ¬(T1Space (sp15)) :=
  have _h3465 : Nonempty (sp38) := condition727
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1571 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h3468 : Nonempty (sp38) := condition727
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1572 : ¬(T2Space (sp15)) :=
  have _h3471 : Nonempty (sp38) := condition727
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1573 : TopologyByExample.DSpace (sp15) :=
  propLogic36 _ _ fact652 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1574 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic31 _ _ fact653 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1575 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic31 _ _ fact654 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1576 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic27 _ _ fact655 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1577 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic39 _ _ _ fact656 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1578 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic31 _ _ fact657 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1579 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic31 _ _ fact658 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1580 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic36 _ _ fact659 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1581 : ¬(CompactSpace (sp15)) :=
  propLogic31 _ _ fact660 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1582 : LocallyCompactSpace (sp15) :=
  propLogic36 _ _ fact661 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1583 : PrespectralSpace (sp15) :=
  propLogic36 _ _ fact662 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1584 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic36 _ _ fact663 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1585 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic31 _ _ fact664 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1586 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h3500 : Nonempty (sp38) := condition727
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1587 : ¬(Finite (sp15)) :=
  propLogic31 _ _ fact666 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1588 : Countable (sp15) :=
  propLogic36 _ _ fact667 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1589 : FirstCountableTopology (sp15) :=
  propLogic36 _ _ fact668 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1590 : SecondCountableTopology (sp15) :=
  propLogic36 _ _ fact669 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1591 : BaireSpace (sp15) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1592 : T0Space (sp15) :=
  propLogic36 _ _ fact671 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1593 : TopologyByExample.TDSpace (sp42) :=
  propLogic36 _ _ fact672 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact1594 : ¬(T1Space (sp42)) :=
  have _h3517 : Nonempty (sp67) := condition752
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1595 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h3520 : Nonempty (sp67) := condition752
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1596 : ¬(T2Space (sp42)) :=
  have _h3523 : Nonempty (sp67) := condition752
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1597 : TopologyByExample.DSpace (sp42) :=
  propLogic36 _ _ fact676 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1598 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic31 _ _ fact677 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1599 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic31 _ _ fact678 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1600 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic27 _ _ fact679 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1601 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic39 _ _ _ fact680 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1602 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic31 _ _ fact681 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1603 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic31 _ _ fact682 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1604 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic36 _ _ fact683 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1605 : ¬(CompactSpace (sp42)) :=
  propLogic31 _ _ fact684 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1606 : LocallyCompactSpace (sp42) :=
  propLogic36 _ _ fact685 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1607 : PrespectralSpace (sp42) :=
  propLogic36 _ _ fact686 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1608 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic36 _ _ fact687 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1609 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic31 _ _ fact688 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1610 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h3552 : Nonempty (sp67) := condition752
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1611 : ¬(Finite (sp42)) :=
  propLogic31 _ _ fact690 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1612 : Countable (sp42) :=
  propLogic36 _ _ fact691 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1613 : FirstCountableTopology (sp42) :=
  propLogic36 _ _ fact692 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1614 : SecondCountableTopology (sp42) :=
  propLogic36 _ _ fact693 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1615 : BaireSpace (sp42) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1616 : T0Space (sp42) :=
  propLogic36 _ _ fact695 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1617 : TopologyByExample.DSpace (sp57) :=
  propLogic34 _ _ _ Shared03.fact692 Shared03.fact338 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1618 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic34 _ _ _ Shared03.fact694 Shared03.fact356 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1619 : TopologyByExample.SoberSpace (sp57) :=
  propLogic34 _ _ _ Shared03.fact693 Shared03.fact350 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1620 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic34 _ _ _ Shared02.fact260 Shared03.fact348 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1621 : BaireSpace (sp57) :=
  propLogic34 _ _ _ Shared02.fact249 Shared03.fact333 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1622 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic14 _ _ fact726 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact1623 : ¬(T1Space (sp3)) :=
  propLogic13 _ _ fact1622 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1624 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic14 _ _ fact732 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1625 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic2 _ _ fact1624 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1626 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp17)))
private theorem fact1627 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp17)) :=
  have _h3589 : Nonempty (sp38) := condition727
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1628 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic12 _ _ fact1627 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp17)))
private theorem fact1629 : ¬(T2Space (sp3)) :=
  propLogic24 _ _ _ fact1626 fact1628 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1630 : TopologyByExample.DSpace (sp3) :=
  propLogic16 _ _ fact731 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1631 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic14 _ _ fact733 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1632 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic12 _ _ fact734 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1633 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic97 _ _ _ fact735 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1634 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic14 _ _ fact736 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1635 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic14 _ _ fact737 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1636 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic16 _ _ fact738 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1637 : CompactSpace (sp3) :=
  propLogic16 _ _ fact739 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1638 : LocallyCompactSpace (sp3) :=
  propLogic16 _ _ fact740 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1639 : PrespectralSpace (sp3) :=
  propLogic16 _ _ fact741 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1640 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic16 _ _ fact742 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1641 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic14 _ _ fact743 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1642 : PreconnectedSpace (sp3) :=
  propLogic1 _ _ fact1626 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact1643 : ¬(IndiscreteTopology (sp3)) :=
  propLogic2 _ _ fact1641 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact1644 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic43 _ _ _ fact1642 fact1643 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact1645 : ¬(Finite (sp3)) :=
  propLogic14 _ _ fact745 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1646 : Countable (sp3) :=
  propLogic16 _ _ fact746 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1647 : FirstCountableTopology (sp3) :=
  propLogic16 _ _ fact747 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1648 : SecondCountableTopology (sp3) :=
  propLogic16 _ _ fact748 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1649 : BaireSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1650 : T0Space (sp3) :=
  propLogic16 _ _ fact750 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1651 : TopologyByExample.TDSpace (sp22) :=
  propLogic16 _ _ fact751 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1652 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp45)))
private theorem fact1653 : PreconnectedSpace (sp22) :=
  propLogic1 _ _ fact1652 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1654 : TopologyByExample.HasIsolatedPoint (sp22) :=
  propLogic15 _ («conditional_rule.closed-extension-isolated-point» (X := (sp45)))
private theorem fact1655 : PreconnectedSpace (sp45) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (sp67)))
private theorem fact1656 : ¬(TotallyDisconnectedSpace (sp67)) :=
  propLogic29 _ _ _ Shared02.fact132 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1657 : ¬(TopologyByExample.HasDispersionPoint (sp45)) :=
  propLogic114 _ _ fact1656 («conditional_rule.open-extension-dispersion-point» (X := (sp67)))
private theorem fact1658 : ¬(CompletelyNormalSpace (sp67)) :=
  propLogic29 _ _ _ Shared02.fact117 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1659 : ¬(CompletelyNormalSpace (sp45)) :=
  propLogic31 _ _ fact1658 («conditional_rule.open-extension-completely-normal» (X := (sp67)))
private theorem fact1660 : ¬(TopologyByExample.BiconnectedSpace (sp45)) :=
  propLogic116 _ _ _ _ fact753 fact1657 fact1659 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp45)) (h1 := h1) (h3 := h3))
private theorem fact1661 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic117 _ _ _ fact1655 fact1660 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp45)))
private theorem fact1662 : ¬(Subsingleton (sp22)) :=
  propLogic13 _ _ fact1661 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp22)))
private theorem fact1663 : ¬(T1Space (sp22)) :=
  propLogic59 _ _ _ _ fact1653 fact1654 fact1662 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp22)))
private theorem fact1664 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic14 _ _ fact757 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1665 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic2 _ _ fact1664 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1666 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp45)) :=
  have _h3668 : Nonempty (sp67) := condition752
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp67)))
private theorem fact1667 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic12 _ _ fact1666 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp45)))
private theorem fact1668 : ¬(T2Space (sp22)) :=
  propLogic24 _ _ _ fact1652 fact1667 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1669 : TopologyByExample.DSpace (sp22) :=
  propLogic16 _ _ fact756 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1670 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic14 _ _ fact758 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1671 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic12 _ _ fact759 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1672 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic97 _ _ _ fact760 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1673 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic14 _ _ fact761 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1674 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic14 _ _ fact762 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1675 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic16 _ _ fact763 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1676 : CompactSpace (sp22) :=
  propLogic16 _ _ fact764 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1677 : LocallyCompactSpace (sp22) :=
  propLogic16 _ _ fact765 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1678 : PrespectralSpace (sp22) :=
  propLogic16 _ _ fact766 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1679 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic16 _ _ fact767 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1680 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic14 _ _ fact768 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1681 : ¬(IndiscreteTopology (sp22)) :=
  propLogic2 _ _ fact1680 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1682 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic43 _ _ _ fact1653 fact1681 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1683 : ¬(Finite (sp22)) :=
  propLogic14 _ _ fact770 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1684 : Countable (sp22) :=
  propLogic16 _ _ fact771 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1685 : FirstCountableTopology (sp22) :=
  propLogic16 _ _ fact772 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1686 : SecondCountableTopology (sp22) :=
  propLogic16 _ _ fact773 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1687 : BaireSpace (sp22) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1688 : T0Space (sp22) :=
  propLogic16 _ _ fact775 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1689 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic31 _ _ Shared02.fact1087 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1690 : Nonempty (sp57) := by
  have h3716 : Nonempty TopologyByExample.NatTopScottSpace := condition777
  let : Nonempty TopologyByExample.NatTopScottSpace := h3716
  have h3715 : Nonempty (sp57) := inferInstance
  exact h3715
private theorem fact1691 : ¬(T1Space (sp30)) :=
  have _h3717 : Nonempty (sp57) := condition1690
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1692 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3720 : Nonempty (sp57) := condition1690
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1693 : ¬(T2Space (sp30)) :=
  have _h3723 : Nonempty (sp57) := condition1690
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1694 : TopologyByExample.DSpace (sp30) :=
  propLogic36 _ _ fact1617 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1695 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic36 _ _ fact1618 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1696 : TopologyByExample.SoberSpace (sp30) :=
  propLogic36 _ _ fact1619 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1697 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic31 _ _ Shared02.fact1066 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1698 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic36 _ _ fact1620 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1699 : TopologyByExample.BSpace (sp30) :=
  propLogic36 _ _ Shared02.fact1067 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1700 : TopologyByExample.CSpace (sp30) :=
  propLogic36 _ _ Shared02.fact1068 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1701 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic36 _ _ Shared02.fact1073 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1702 : CompactSpace (sp30) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1703 : LocallyCompactSpace (sp30) :=
  propLogic36 _ _ Shared02.fact1084 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1704 : PrespectralSpace (sp30) :=
  propLogic36 _ _ Shared02.fact1072 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1705 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic36 _ _ Shared02.fact1069 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1706 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic31 _ _ Shared02.fact1085 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1707 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3752 : Nonempty (sp57) := condition1690
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1708 : ¬(Finite (sp30)) :=
  propLogic31 _ _ Shared02.fact1076 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1709 : Countable (sp30) :=
  propLogic36 _ _ Shared02.fact1074 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1710 : FirstCountableTopology (sp30) :=
  propLogic36 _ _ Shared02.fact1077 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1711 : SecondCountableTopology (sp30) :=
  propLogic36 _ _ Shared02.fact1086 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1712 : BaireSpace (sp30) :=
  propLogic36 _ _ fact1621 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1713 : T0Space (sp30) :=
  propLogic36 _ _ Shared02.fact1088 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1714 : TopologyByExample.TDSpace (sp61) :=
  propLogic36 _ _ Shared03.fact352 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1715 : ¬(T1Space (sp61)) :=
  have _h3769 : Nonempty TopologyByExample.KhalimskyLine := condition535
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1716 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h3772 : Nonempty TopologyByExample.KhalimskyLine := condition535
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1717 : ¬(T2Space (sp61)) :=
  have _h3775 : Nonempty TopologyByExample.KhalimskyLine := condition535
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1718 : TopologyByExample.DSpace (sp61) :=
  propLogic36 _ _ Shared03.fact338 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1719 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic36 _ _ Shared03.fact356 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1720 : TopologyByExample.SoberSpace (sp61) :=
  propLogic36 _ _ Shared03.fact350 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1721 : AlexandrovDiscrete (sp61) :=
  propLogic36 _ _ Shared03.fact235 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1722 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic36 _ _ Shared03.fact348 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1723 : TopologyByExample.BSpace (sp61) :=
  propLogic36 _ _ Shared03.fact332 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1724 : TopologyByExample.CSpace (sp61) :=
  propLogic36 _ _ Shared03.fact335 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1725 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic36 _ _ Shared03.fact237 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1726 : CompactSpace (sp61) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1727 : LocallyCompactSpace (sp61) :=
  propLogic36 _ _ Shared03.fact236 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1728 : PrespectralSpace (sp61) :=
  propLogic36 _ _ Shared03.fact336 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1729 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic36 _ _ Shared03.fact222 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1730 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic31 _ _ Shared03.fact269 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1731 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h3804 : Nonempty TopologyByExample.KhalimskyLine := condition535
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1732 : ¬(Finite (sp61)) :=
  propLogic31 _ _ Shared03.fact339 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1733 : Countable (sp61) :=
  propLogic36 _ _ Shared03.fact245 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1734 : FirstCountableTopology (sp61) :=
  propLogic36 _ _ Shared03.fact340 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1735 : SecondCountableTopology (sp61) :=
  propLogic36 _ _ Shared03.fact349 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1736 : BaireSpace (sp61) :=
  propLogic36 _ _ Shared03.fact333 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1737 : T0Space (sp61) :=
  propLogic36 _ _ Shared03.fact288 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1738 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic8 _ _ _ Shared00.fact367 Shared00.fact369 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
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
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared01.fact929, Shared01.fact936, fact28, fact30, Shared01.fact922, fact32, fact34, fact37, fact39, fact50, fact52, Shared01.fact919, fact54, fact56, fact57, fact59, fact64, fact65, fact68, fact73, fact78, fact81, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true Shared01.fact929) (dec_false Shared01.fact936) (dec_false fact28) (dec_false fact30) (dec_false Shared01.fact922) (dec_false fact32) (dec_false fact34) (dec_false fact37) (dec_false fact39) (dec_false fact50) (dec_false fact52) (dec_true Shared01.fact919) (dec_false fact54) (dec_true fact56) (dec_false fact57) (dec_false fact59) (dec_false fact64) (dec_false fact65) (dec_false fact68) (dec_false fact73) (dec_false fact78) (dec_false fact81) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared01.fact934, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared01.fact1189, Shared01.fact1193, fact86, fact88, Shared01.fact1188, fact90, fact92, fact94, fact96, fact98, fact100, Shared01.fact1184, fact102, fact104, fact106, fact108, fact110, fact112, fact114, fact116, fact118, fact120, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false Shared01.fact1189) (dec_false Shared01.fact1193) (dec_false fact86) (dec_false fact88) (dec_true Shared01.fact1188) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_true Shared01.fact1184) (dec_false fact102) (dec_true fact104) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_false fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared01.fact1191, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact123, fact124, fact85, fact87, Shared03.fact998, fact89, fact91, fact93, fact95, fact97, fact99, Shared03.fact997, fact101, fact103, fact105, fact107, fact109, fact111, fact113, fact115, fact117, fact119, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact123) (dec_true fact124) (dec_false fact85) (dec_false fact87) (dec_true Shared03.fact998) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_true Shared03.fact997) (dec_false fact101) (dec_true fact103) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact999, realises31⟩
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
-- 10000000000101000000100: sum(long-ray, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness228 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises228 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1058817 : Nat).testBit i.val) :=
  Core.mk_realises 1058817 (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_false fact203) (dec_true fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow228 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058817 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact214, realises228⟩
-- 10001000000101000000100: sum(long-ray, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact215, fact216, fact217, fact218, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  Core.mk_realises 1058833 (dec_true fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_true fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_true fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_true fact236) (dec_false fact237) (dec_false fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact239, realises230⟩
-- 11001000000101000000100: sum(long-ray, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  Core.mk_realises 1058835 (dec_true fact240) (dec_true fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true fact251) (dec_false fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_true fact260) (dec_false fact261) (dec_false fact262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact263, realises231⟩
-- 00000000000111000000100: open-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness235 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact264, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises235 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false fact264) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_true fact277) (dec_true fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow235 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact289, realises235⟩
-- 00000000000101010000100: sum(long-ray, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness279 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises279 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  Core.mk_realises 1091584 (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_true fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_true fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow279 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact313, realises279⟩
-- 00001000000101010000100: sum(long-ray, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises281 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  Core.mk_realises 1091600 (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_false fact335) (dec_false fact336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact337, realises281⟩
-- 10001000000101010000100: sum(long-ray, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness282 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises282 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  Core.mk_realises 1091601 (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_true fact349) (dec_false fact350) (dec_true fact351) (dec_false fact352) (dec_true fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_false fact359) (dec_false fact360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact361, realises282⟩
-- 11001000000101010000100: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness283 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises283 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  Core.mk_realises 1091603 (dec_true fact362) (dec_true fact363) (dec_false fact364) (dec_false fact365) (dec_true fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_false fact374) (dec_true fact375) (dec_false fact376) (dec_true fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_false fact383) (dec_false fact384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, fact385, realises283⟩
-- 00000000000111010000100: open-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness287 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact386, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises287 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  Core.mk_realises 1095680 (dec_false fact386) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_true fact398) (dec_true fact399) (dec_true fact400) (dec_false fact401) (dec_true fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_true fact407) (dec_false fact408) (dec_false fact409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact410, realises287⟩
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact411, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact411) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_true fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_true fact423) (dec_true fact424) (dec_true fact425) (dec_false fact426) (dec_true fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_true fact432) (dec_false fact433) (dec_false fact434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact435, realises290⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.fact928, Shared01.fact935, fact27, fact29, Shared01.fact921, fact31, fact33, fact436, fact437, fact438, fact439, Shared01.fact918, fact53, fact55, fact440, fact58, fact441, fact442, fact443, fact444, fact446, fact448, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true Shared01.fact928) (dec_false Shared01.fact935) (dec_false fact27) (dec_false fact29) (dec_false Shared01.fact921) (dec_false fact31) (dec_false fact33) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_true Shared01.fact918) (dec_false fact53) (dec_true fact55) (dec_false fact440) (dec_false fact58) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_true fact446) (dec_true fact448) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact933, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_true fact460) (dec_false fact461) (dec_true fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_true fact469) (dec_true fact470) (dec_false fact471)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact472, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact473, fact474, fact475, fact476, fact478, fact480, fact482, fact483, fact485, fact487, fact489, fact491, fact493, fact495, fact497, fact499, fact501, fact502, fact503, fact505, fact507, fact509, fact511⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact478) (dec_false fact480) (dec_false fact482) (dec_false fact483) (dec_false fact485) (dec_false fact487) (dec_false fact489) (dec_true fact491) (dec_false fact493) (dec_true fact495) (dec_true fact497) (dec_false fact499) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact505) (dec_true fact507) (dec_true fact509) (dec_false fact511)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact513, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact514, fact515, fact516, fact517, fact477, fact479, fact481, fact518, fact484, fact486, fact488, fact490, fact492, fact494, fact496, fact498, fact500, fact519, fact520, fact504, fact506, fact508, fact510⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact477) (dec_false fact479) (dec_false fact481) (dec_false fact518) (dec_false fact484) (dec_false fact486) (dec_false fact488) (dec_true fact490) (dec_false fact492) (dec_true fact494) (dec_true fact496) (dec_false fact498) (dec_false fact500) (dec_false fact519) (dec_false fact520) (dec_false fact504) (dec_true fact506) (dec_true fact508) (dec_false fact510)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact512, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact521, fact522, fact523, fact524, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact534, fact538, fact540, fact542, fact544, fact546, fact547, fact548, fact550, fact552, fact554, fact555⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_true fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact534) (dec_false fact538) (dec_true fact540) (dec_true fact542) (dec_false fact544) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact550) (dec_true fact552) (dec_true fact554) (dec_false fact555)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact557, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_true fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_true fact569) (dec_false fact570) (dec_true fact571) (dec_true fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_true fact578) (dec_true fact579) (dec_false fact580)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact581, realises358⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact127, fact126, fact130, fact125, fact133, fact135, fact137, fact585, fact586, fact590, fact589, fact591, fact594, fact588, fact595, fact147, fact596, fact153, fact598, fact156, fact592, fact599, fact163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact127) (dec_true fact126) (dec_true fact130) (dec_true fact125) (dec_true fact133) (dec_true fact135) (dec_true fact137) (dec_false fact585) (dec_false fact586) (dec_false fact590) (dec_false fact589) (dec_false fact591) (dec_false fact594) (dec_false fact588) (dec_false fact595) (dec_true fact147) (dec_false fact596) (dec_false fact153) (dec_false fact598) (dec_true fact156) (dec_true fact592) (dec_true fact599) (dec_false fact163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact165, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact600, fact601, fact602, fact603, fact605, fact607, fact609, fact610, fact612, fact614, fact616, fact618, fact620, fact622, fact624, fact626, fact628, fact629, fact630, fact632, fact634, fact636, fact638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact605) (dec_false fact607) (dec_false fact609) (dec_false fact610) (dec_false fact612) (dec_false fact614) (dec_false fact616) (dec_true fact618) (dec_false fact620) (dec_true fact622) (dec_true fact624) (dec_true fact626) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_true fact632) (dec_true fact634) (dec_true fact636) (dec_false fact638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact640, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact641, fact642, fact643, fact644, fact604, fact606, fact608, fact645, fact611, fact613, fact615, fact617, fact619, fact621, fact623, fact625, fact627, fact646, fact647, fact631, fact633, fact635, fact637⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact604) (dec_false fact606) (dec_false fact608) (dec_false fact645) (dec_false fact611) (dec_false fact613) (dec_false fact615) (dec_true fact617) (dec_false fact619) (dec_true fact621) (dec_true fact623) (dec_true fact625) (dec_false fact627) (dec_false fact646) (dec_false fact647) (dec_true fact631) (dec_true fact633) (dec_true fact635) (dec_false fact637)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact639, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_true fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_true fact659) (dec_false fact660) (dec_true fact661) (dec_true fact662) (dec_true fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_true fact667) (dec_true fact668) (dec_true fact669) (dec_false fact670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact671, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_true fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_false fact684) (dec_true fact685) (dec_true fact686) (dec_true fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691) (dec_true fact692) (dec_true fact693) (dec_false fact694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact695, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact706, fact708, fact709, fact710, fact711, fact712, fact714, fact715, fact716, fact717, fact719, fact720, fact721, fact722⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_true fact704) (dec_true fact706) (dec_true fact708) (dec_true fact709) (dec_false fact710) (dec_true fact711) (dec_true fact712) (dec_true fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_true fact719) (dec_true fact720) (dec_true fact721) (dec_false fact722)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact723, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact724, Shared01.fact900, Shared01.fact880, Shared01.fact905, Shared01.fact870, Shared01.fact906, Shared01.fact892, fact725, Shared01.fact888, fact705, fact707, Shared01.fact869, Shared01.fact862, Shared01.fact881, Shared01.fact866, fact713, Shared01.fact883, Shared01.fact907, Shared01.fact872, fact718, Shared01.fact874, Shared01.fact891, Shared01.fact858⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact724) (dec_false Shared01.fact900) (dec_false Shared01.fact880) (dec_false Shared01.fact905) (dec_false Shared01.fact870) (dec_false Shared01.fact906) (dec_false Shared01.fact892) (dec_true fact725) (dec_true Shared01.fact888) (dec_true fact705) (dec_true fact707) (dec_true Shared01.fact869) (dec_false Shared01.fact862) (dec_true Shared01.fact881) (dec_true Shared01.fact866) (dec_true fact713) (dec_false Shared01.fact883) (dec_false Shared01.fact907) (dec_false Shared01.fact872) (dec_true fact718) (dec_true Shared01.fact874) (dec_true Shared01.fact891) (dec_false Shared01.fact858)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact895, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact726, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact726) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_true fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_true fact738) (dec_true fact739) (dec_true fact740) (dec_true fact741) (dec_true fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_true fact746) (dec_true fact747) (dec_true fact748) (dec_false fact749)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact750, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact751, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact751) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_true fact766) (dec_true fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771) (dec_true fact772) (dec_true fact773) (dec_false fact774)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact775, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact776, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact776) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_true fact786) (dec_true fact787) (dec_true fact788) (dec_true fact789) (dec_true fact790) (dec_true fact791) (dec_true fact792) (dec_true fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_true fact797) (dec_true fact798) (dec_true fact799) (dec_false fact800)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact801, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact802, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact802) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_true fact811) (dec_true fact812) (dec_true fact813) (dec_true fact814) (dec_true fact815) (dec_true fact816) (dec_true fact817) (dec_true fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822) (dec_true fact823) (dec_true fact824) (dec_false fact825)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact826, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact827, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact827) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_true fact840) (dec_false fact841) (dec_true fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_true fact851)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact852, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact853, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false fact853) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_true fact866) (dec_false fact867) (dec_true fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact878, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact879, fact880, fact881, fact882, fact883, fact885, fact884, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_true fact883) (dec_true fact885) (dec_true fact884) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_true fact890) (dec_false fact891) (dec_true fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact902, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact903, fact905, fact906, fact907, fact909, fact912, fact911, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact931⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact903) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_true fact909) (dec_true fact912) (dec_true fact911) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917) (dec_true fact918) (dec_true fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_true fact931)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact932, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact933, fact934, fact935, fact936, fact937, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_true fact939) (dec_true fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_true fact945) (dec_true fact946) (dec_true fact947) (dec_false fact948) (dec_true fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact957)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact958, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨Shared02.fact237, Shared02.fact236, fact41, fact959, fact908, fact938, fact910, fact36, fact38, fact49, fact51, Shared02.fact234, Shared02.fact227, Shared02.fact233, fact48, fact949, fact63, fact47, fact67, fact72, fact77, fact80, fact930⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true Shared02.fact237) (dec_true Shared02.fact236) (dec_true fact41) (dec_true fact959) (dec_true fact908) (dec_true fact938) (dec_true fact910) (dec_false fact36) (dec_false fact38) (dec_false fact49) (dec_false fact51) (dec_true Shared02.fact234) (dec_true Shared02.fact227) (dec_true Shared02.fact233) (dec_false fact48) (dec_true fact949) (dec_false fact63) (dec_false fact47) (dec_false fact67) (dec_false fact72) (dec_false fact77) (dec_false fact80) (dec_true fact930)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, Shared02.fact239, realises629⟩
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
-- 00001110000101000000101: sum(long-ray, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness760 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1009, fact1010, fact1011, fact1012, fact1013, fact1015, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1036⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises760 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5253232 : Nat).testBit i.val) :=
  Core.mk_realises 5253232 (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013) (dec_true fact1015) (dec_true fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_true fact1022) (dec_false fact1023) (dec_true fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_true fact1031) (dec_false fact1032) (dec_true fact1036)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow760 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253232 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1037, realises760⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1038, fact1039, fact1040, fact1041, fact1042, fact1044, fact1043, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_true fact1042) (dec_true fact1044) (dec_true fact1043) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_true fact1049) (dec_false fact1050) (dec_true fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_true fact1058) (dec_false fact1059) (dec_true fact1060)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1061, realises761⟩
-- 00000000000111000000101: closed-extension(open-extension(sum(long-ray, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness768 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1062, fact1064, fact1066, fact1070, fact1063, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1065, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises768 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  Core.mk_realises 5257216 (dec_false fact1062) (dec_false fact1064) (dec_false fact1066) (dec_false fact1070) (dec_false fact1063) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_true fact1077) (dec_true fact1078) (dec_true fact1079) (dec_false fact1080) (dec_false fact1065) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_true fact1085) (dec_false fact1086) (dec_true fact1087)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow768 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1088, realises768⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_true fact1100) (dec_false fact1101) (dec_true fact1102) (dec_false fact1103) (dec_true fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_true fact1109) (dec_false fact1110) (dec_true fact1111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1112, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1113, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact1113) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_true fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_false fact1126) (dec_true fact1127) (dec_false fact1128) (dec_true fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134) (dec_false fact1135) (dec_true fact1136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1137, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_true fact1149) (dec_false fact1150) (dec_true fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_true fact1158) (dec_false fact1159) (dec_true fact1160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1161, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_true fact1167) (dec_true fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_true fact1173) (dec_false fact1174) (dec_true fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_true fact1182) (dec_false fact1183) (dec_true fact1184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1185, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_true fact1190) (dec_true fact1191) (dec_true fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_true fact1197) (dec_false fact1198) (dec_true fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_true fact1206) (dec_false fact1207) (dec_true fact1208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1209, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared03.fact398, Shared03.fact386, Shared03.fact391, Shared03.fact385, fact219, fact1014, fact1016, Shared03.fact390, Shared03.fact412, Shared03.fact397, Shared03.fact399, Shared03.fact405, Shared03.fact401, Shared03.fact404, Shared03.fact396, Shared03.fact400, Shared03.fact411, Shared03.fact395, Shared03.fact409, Shared03.fact408, Shared03.fact410, Shared03.fact413, fact1035⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared03.fact398) (dec_true Shared03.fact386) (dec_true Shared03.fact391) (dec_true Shared03.fact385) (dec_true fact219) (dec_true fact1014) (dec_true fact1016) (dec_false Shared03.fact390) (dec_false Shared03.fact412) (dec_false Shared03.fact397) (dec_false Shared03.fact399) (dec_true Shared03.fact405) (dec_false Shared03.fact401) (dec_true Shared03.fact404) (dec_false Shared03.fact396) (dec_true Shared03.fact400) (dec_false Shared03.fact411) (dec_false Shared03.fact395) (dec_false Shared03.fact409) (dec_false Shared03.fact408) (dec_true Shared03.fact410) (dec_false Shared03.fact413) (dec_true fact1035)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared03.fact414, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_true fact1214) (dec_true fact1215) (dec_true fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_true fact1221) (dec_true fact1222) (dec_true fact1223) (dec_false fact1224) (dec_true fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1230) (dec_false fact1231) (dec_true fact1232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1233, realises842⟩
-- 11001110000000000000111: product(metric-fan, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness894 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1234, fact1235, fact1237, fact1238, fact1239, fact1241, fact1240, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises894 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  Core.mk_realises 7340147 (dec_true fact1234) (dec_true fact1235) (dec_false fact1237) (dec_false fact1238) (dec_true fact1239) (dec_true fact1241) (dec_true fact1240) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255) (dec_true fact1256) (dec_true fact1257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow894 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1258, realises894⟩
-- 10001110000010000000111: open-extension(product(metric-fan, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness901 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1259, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises901 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7344241 : Nat).testBit i.val) :=
  Core.mk_realises 7344241 (dec_true fact1259) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_true fact1264) (dec_true fact1265) (dec_true fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_true fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_true fact1281) (dec_true fact1282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow901 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344241 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1283, realises901⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1284, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1284) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_true fact1296) (dec_false fact1297) (dec_true fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_true fact1306) (dec_true fact1307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1308, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1309, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1309) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_true fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1321) (dec_false fact1322) (dec_true fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_true fact1330) (dec_true fact1331) (dec_true fact1332)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1333, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1334, fact1335, fact1336, fact1337, fact1338, fact1340, fact1339, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_true fact1338) (dec_true fact1340) (dec_true fact1339) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_false fact1346) (dec_true fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_true fact1354) (dec_true fact1355) (dec_true fact1356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1357, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_true fact1362) (dec_true fact1363) (dec_true fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_true fact1369) (dec_false fact1370) (dec_true fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_true fact1378) (dec_true fact1379) (dec_true fact1380)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1381, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared03.fact363, Shared03.fact362, Shared03.fact378, Shared03.fact382, Shared03.fact375, fact5, Shared03.fact380, Shared03.fact359, Shared03.fact379, Shared03.fact358, Shared03.fact364, Shared03.fact372, Shared03.fact368, Shared03.fact371, Shared03.fact357, Shared03.fact365, Shared03.fact376, Shared03.fact383, Shared03.fact377, Shared03.fact374, fact445, fact447, Shared03.fact361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared03.fact363) (dec_true Shared03.fact362) (dec_false Shared03.fact378) (dec_false Shared03.fact382) (dec_true Shared03.fact375) (dec_true fact5) (dec_true Shared03.fact380) (dec_false Shared03.fact359) (dec_false Shared03.fact379) (dec_false Shared03.fact358) (dec_false Shared03.fact364) (dec_true Shared03.fact372) (dec_false Shared03.fact368) (dec_true Shared03.fact371) (dec_false Shared03.fact357) (dec_false Shared03.fact365) (dec_false Shared03.fact376) (dec_false Shared03.fact383) (dec_false Shared03.fact377) (dec_false Shared03.fact374) (dec_true fact445) (dec_true fact447) (dec_true Shared03.fact361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared03.fact381, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1382, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1382) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_true fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_true fact1396) (dec_false fact1397) (dec_true fact1398) (dec_true fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_true fact1405) (dec_true fact1406) (dec_true fact1407)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1408, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1409, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1409) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_true fact1421) (dec_false fact1422) (dec_true fact1423) (dec_true fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_true fact1430) (dec_true fact1431) (dec_true fact1432)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1433, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1434, fact1435, fact1436, fact1437, fact1438, fact1441, fact1442, fact1443, fact1445, fact1447, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1462⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438) (dec_true fact1441) (dec_true fact1442) (dec_false fact1443) (dec_false fact1445) (dec_false fact1447) (dec_false fact1449) (dec_true fact1450) (dec_false fact1451) (dec_true fact1452) (dec_true fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_true fact1460) (dec_true fact1462)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1463, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1464, fact1465, fact1466, fact1467, fact525, fact1440, fact1439, fact1468, fact1444, fact1446, fact1448, fact533, fact537, fact539, fact541, fact543, fact545, fact1469, fact1470, fact549, fact551, fact553, fact1461⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_true fact525) (dec_true fact1440) (dec_true fact1439) (dec_false fact1468) (dec_false fact1444) (dec_false fact1446) (dec_false fact1448) (dec_true fact533) (dec_false fact537) (dec_true fact539) (dec_true fact541) (dec_false fact543) (dec_false fact545) (dec_false fact1469) (dec_false fact1470) (dec_false fact549) (dec_true fact551) (dec_true fact553) (dec_true fact1461)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact556, realises932⟩
-- 10000000000000000001111: sum(metric-fan, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1016 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1016 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  Core.mk_realises 7864321 (dec_true fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_true fact1490) (dec_true fact1491) (dec_true fact1492) (dec_true fact1493)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1016 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1494, realises1016⟩
-- 10001110000010010001111: open-extension(metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1070 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) := ⟨fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1070 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)) = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  Core.mk_realises 7901297 (dec_true fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_true fact1499) (dec_true fact1500) (dec_true fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_true fact1507) (dec_false fact1508) (dec_false fact1509) (dec_true fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_true fact1514) (dec_true fact1515) (dec_true fact1516) (dec_true fact1517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1070 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MetricFan)), inferInstance, fact1518, realises1070⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1519, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1519) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_true fact1531) (dec_false fact1532) (dec_true fact1533) (dec_true fact1534) (dec_true fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541) (dec_true fact1542)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1543, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1544, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1544) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_true fact1556) (dec_false fact1557) (dec_true fact1558) (dec_true fact1559) (dec_true fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566) (dec_true fact1567)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1568, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_true fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_true fact1580) (dec_false fact1581) (dec_true fact1582) (dec_true fact1583) (dec_true fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590) (dec_true fact1591)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1592, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_true fact1604) (dec_false fact1605) (dec_true fact1606) (dec_true fact1607) (dec_true fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_true fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1616, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared02.fact1087, Shared02.fact1093, Shared02.fact1083, Shared02.fact1098, fact1617, fact1618, fact1619, Shared02.fact1066, fact1620, Shared02.fact1067, Shared02.fact1068, Shared02.fact1073, Shared02.fact1070, Shared02.fact1084, Shared02.fact1072, Shared02.fact1069, Shared02.fact1085, Shared02.fact1099, Shared02.fact1076, Shared02.fact1074, Shared02.fact1077, Shared02.fact1086, fact1621⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared02.fact1087) (dec_false Shared02.fact1093) (dec_false Shared02.fact1083) (dec_false Shared02.fact1098) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619) (dec_false Shared02.fact1066) (dec_true fact1620) (dec_true Shared02.fact1067) (dec_true Shared02.fact1068) (dec_true Shared02.fact1073) (dec_false Shared02.fact1070) (dec_true Shared02.fact1084) (dec_true Shared02.fact1072) (dec_true Shared02.fact1069) (dec_false Shared02.fact1085) (dec_false Shared02.fact1099) (dec_false Shared02.fact1076) (dec_true Shared02.fact1074) (dec_true Shared02.fact1077) (dec_true Shared02.fact1086) (dec_true fact1621)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared02.fact1088, realises1082⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1622, fact1623, fact1625, fact1629, fact1630, fact1624, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1622) (dec_false fact1623) (dec_false fact1625) (dec_false fact1629) (dec_true fact1630) (dec_false fact1624) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_true fact1636) (dec_true fact1637) (dec_true fact1638) (dec_true fact1639) (dec_true fact1640) (dec_false fact1641) (dec_false fact1644) (dec_false fact1645) (dec_true fact1646) (dec_true fact1647) (dec_true fact1648) (dec_true fact1649)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1650, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1651, fact1663, fact1665, fact1668, fact1669, fact1664, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1651) (dec_false fact1663) (dec_false fact1665) (dec_false fact1668) (dec_true fact1669) (dec_false fact1664) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_true fact1675) (dec_true fact1676) (dec_true fact1677) (dec_true fact1678) (dec_true fact1679) (dec_false fact1680) (dec_false fact1682) (dec_false fact1683) (dec_true fact1684) (dec_true fact1685) (dec_true fact1686) (dec_true fact1687)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1688, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1689, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1689) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_true fact1694) (dec_true fact1695) (dec_true fact1696) (dec_false fact1697) (dec_true fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701) (dec_true fact1702) (dec_true fact1703) (dec_true fact1704) (dec_true fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_true fact1709) (dec_true fact1710) (dec_true fact1711) (dec_true fact1712)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1713, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1714) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_true fact1718) (dec_true fact1719) (dec_true fact1720) (dec_true fact1721) (dec_true fact1722) (dec_true fact1723) (dec_true fact1724) (dec_true fact1725) (dec_true fact1726) (dec_true fact1727) (dec_true fact1728) (dec_true fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_true fact1733) (dec_true fact1734) (dec_true fact1735) (dec_true fact1736)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1737, realises1098⟩
-- 11111110000000010101111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1111 : (TopologyByExample.TDSpace TopologyByExample.MetricFan) ∧ (T1Space TopologyByExample.MetricFan) ∧ (TopologyByExample.KCSpace TopologyByExample.MetricFan) ∧ (T2Space TopologyByExample.MetricFan) ∧ (TopologyByExample.DSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.SoberSpace TopologyByExample.MetricFan) ∧ (¬(AlexandrovDiscrete TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (¬(PrespectralSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MetricFan) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MetricFan)) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (¬(Finite TopologyByExample.MetricFan)) ∧ (Countable TopologyByExample.MetricFan) ∧ (FirstCountableTopology TopologyByExample.MetricFan) ∧ (SecondCountableTopology TopologyByExample.MetricFan) ∧ (BaireSpace TopologyByExample.MetricFan) := ⟨Shared00.fact384, Shared00.fact379, Shared00.fact371, Shared00.fact370, Shared00.fact380, Shared00.fact388, Shared00.fact376, Shared00.fact363, Shared00.fact385, Shared00.fact366, Shared00.fact365, Shared00.fact377, Shared00.fact374, Shared00.fact362, Shared00.fact375, Shared00.fact372, Shared00.fact383, fact1738, Shared00.fact381, Shared00.fact378, Shared00.fact382, Shared00.fact386, Shared00.fact368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1111 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  Core.mk_realises 8028287 (dec_true Shared00.fact384) (dec_true Shared00.fact379) (dec_true Shared00.fact371) (dec_true Shared00.fact370) (dec_true Shared00.fact380) (dec_true Shared00.fact388) (dec_true Shared00.fact376) (dec_false Shared00.fact363) (dec_false Shared00.fact385) (dec_false Shared00.fact366) (dec_false Shared00.fact365) (dec_false Shared00.fact377) (dec_false Shared00.fact374) (dec_false Shared00.fact362) (dec_false Shared00.fact375) (dec_true Shared00.fact372) (dec_false Shared00.fact383) (dec_true fact1738) (dec_false Shared00.fact381) (dec_true Shared00.fact378) (dec_true Shared00.fact382) (dec_true Shared00.fact386) (dec_true Shared00.fact368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, Shared00.fact387, realises1111⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
