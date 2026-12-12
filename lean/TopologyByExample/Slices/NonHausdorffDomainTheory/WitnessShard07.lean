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
public import TopologyByExample.Operators.CofinitePoint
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
public import TopologyByExample.Spaces.CountableScottLattice
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.ManyChainsTop
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.PosetTwoZeros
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
import TopologyByExample.Theorems.CountableEndomorphisms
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
import TopologyByExample.Theorems.EndomorphismSeries
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FixedFree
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
import TopologyByExample.Theorems.LocalProperties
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
import TopologyByExample.Theorems.PolishSpacesProperties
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
public import TopologyByExample.OpenProblems.Solutions.TbeOp5131
/-!
Generated witness proof shard 07 for explicit study spaces.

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
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp11 := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp12 := (TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp15 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp20 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp21 := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp23 := (TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp25 := (OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp26 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp27 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)
private noncomputable abbrev sp29 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp30 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp31 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp35 := (TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp37 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp39 := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp40 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp41 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp42 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp45 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp46 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp47 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp48 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp49 := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp50 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp51 := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)
private noncomputable abbrev sp52 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp53 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp55 := (OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp56 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp57 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp58 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp59 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp60 := (TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp61 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp62 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp63 := (TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev sp65 := (TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp66 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp67 := TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp68 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp69 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp70 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp71 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp72 := TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp73 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp74 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp75 := TopologyByExample.ClosedExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp76 := TopologyByExample.OpenExtension (TopologyByExample.MetricFan)
private noncomputable abbrev sp77 := TopologyByExample.OpenExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp78 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp79 := (TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp80 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp81 := TopologyByExample.LineWithOrigins Bool
private theorem fact0 : TopologyByExample.TDSpace (sp12) :=
  propLogic79 _ _ _ Shared03.fact651 Shared03.fact896 («conditional_rule.sum-t-d» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp12)) :=
  propLogic41 _ _ _ Shared03.fact899 («conditional_rule.sum-t1» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic34 _ _ _ Shared03.fact655 («conditional_rule.sum-kc-space» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp12)) :=
  propLogic34 _ _ _ Shared03.fact659 («conditional_rule.sum-t2» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp12) :=
  propLogic79 _ _ _ Shared03.fact417 Shared03.fact875 («conditional_rule.sum-d-space» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic79 _ _ _ Shared03.fact660 Shared03.fact901 («conditional_rule.sum-well-filtered» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic41 _ _ _ Shared03.fact894 («conditional_rule.sum-sober» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic34 _ _ _ Shared03.fact648 («conditional_rule.sum-alexandrov» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic34 _ _ _ Shared03.fact656 («conditional_rule.sum-scott» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic34 _ _ _ Shared03.fact647 («conditional_rule.sum-b-space» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic34 _ _ _ Shared03.fact652 («conditional_rule.sum-c-space» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic41 _ _ _ Shared03.fact872 («conditional_rule.sum-core-compact» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(CompactSpace (sp12)) :=
  propLogic34 _ _ _ Shared03.fact388 («conditional_rule.sum-compact» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic41 _ _ _ Shared03.fact884 («conditional_rule.sum-locally-compact» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(PrespectralSpace (sp12)) :=
  propLogic34 _ _ _ Shared03.fact392 («conditional_rule.sum-compact-open-basis» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic34 _ _ _ Shared03.fact382 («conditional_rule.sum-coherent» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic34 _ _ _ Shared03.fact430 («conditional_rule.sum-noetherian» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic34 _ _ _ Shared03.fact661 («conditional_rule.sum-zero-dimensional» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(Finite (sp12)) :=
  propLogic34 _ _ _ Shared03.fact653 («conditional_rule.sum-finite» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Countable (sp12)) :=
  propLogic34 _ _ _ Shared03.fact408 («conditional_rule.sum-countable» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(FirstCountableTopology (sp12)) :=
  propLogic41 _ _ _ Shared03.fact882 («conditional_rule.sum-first-countable» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(SecondCountableTopology (sp12)) :=
  propLogic41 _ _ _ Shared03.fact892 («conditional_rule.sum-second-countable» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(BaireSpace (sp12)) :=
  propLogic41 _ _ _ Shared03.fact862 («conditional_rule.sum-baire» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : T0Space (sp12) :=
  propLogic79 _ _ _ Shared03.fact446 Shared03.fact898 («conditional_rule.sum-t0» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition24 : Nonempty (sp81) := by
  have h52 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h52
  have h53 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h52
    exact (inferInstance))
  let : Nonempty Bool := h53
  have h51 : Nonempty (sp81) := (by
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
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h54 : Nonempty (sp81) := condition24
  have _h56 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic82 _ _ _ Shared03.fact655 («conditional_rule.product-kc-space-factors» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact27 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic35 _ _ _ fact26 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := (sp61)))
private theorem fact28 : ¬(T2Space (sp61)) :=
  have _h61 : Nonempty (sp81) := condition24
  have _h62 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic34 _ _ _ Shared03.fact659 («conditional_rule.product-t2» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact29 : ¬(T2Space (sp25)) :=
  propLogic35 _ _ _ fact28 («conditional_rule.sum-t2» (X := (sp80)) (Y := (sp61)))
private theorem fact30 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic35 _ _ _ Shared02.fact266 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := (sp61)))
private theorem fact31 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic35 _ _ _ Shared02.fact256 («conditional_rule.sum-sober» (X := (sp80)) (Y := (sp61)))
private theorem fact32 : ¬(LocallyPathConnectedSpace (sp80)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact33 : ¬(AlexandrovDiscrete (sp80)) :=
  propLogic5 _ _ fact32 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp80)))
private theorem fact34 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic38 _ _ _ fact33 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := (sp61)))
private theorem fact35 : ¬(TopologyByExample.ScottTopologySpace (sp80)) :=
  propLogic15 _ _ _ Shared03.fact674 fact33 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp80)))
private theorem fact36 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic38 _ _ _ fact35 («conditional_rule.sum-scott» (X := (sp80)) (Y := (sp61)))
private theorem fact37 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact38 : TopologyByExample.KCSpace (sp80) :=
  propLogic119 _ _ _ _ _ _ _ _ _ _ Shared03.fact663 fact37 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact39 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact40 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact41 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact42 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact43 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic9 _ _ _ fact40 fact42 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact44 : ¬(ZeroDimensionalSpace (sp80)) :=
  propLogic26 _ _ fact43 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact45 : ¬(PrespectralSpace (sp80)) :=
  propLogic12 _ _ _ fact38 fact44 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp80)))
private theorem fact46 : ¬(TopologyByExample.BSpace (sp80)) :=
  propLogic5 _ _ fact45 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp80)))
private theorem fact47 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic38 _ _ _ fact46 («conditional_rule.sum-b-space» (X := (sp80)) (Y := (sp61)))
private theorem fact48 : ¬(TopologyByExample.CSpace (sp80)) :=
  propLogic15 _ _ _ Shared03.fact674 fact33 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp80)))
private theorem fact49 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic38 _ _ _ fact48 («conditional_rule.sum-c-space» (X := (sp80)) (Y := (sp61)))
private theorem fact50 : ¬(CompactSpace (sp25)) :=
  propLogic35 _ _ _ Shared02.fact213 («conditional_rule.sum-compact» (X := (sp80)) (Y := (sp61)))
private theorem fact51 : TopologyByExample.SoberSpace (sp80) :=
  propLogic74 _ _ _ _ _ _ _ _ _ _ Shared03.fact663 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact52 : LocallyCompactSpace (sp80) :=
  propLogic17 _ _ _ fact51 Shared03.fact671 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp80)))
private theorem fact53 : LocallyCompactSpace (sp61) :=
  propLogic18 _ _ _ Shared03.fact400 Shared03.fact171 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact54 : LocallyCompactSpace (sp25) :=
  propLogic36 _ _ _ fact52 fact53 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := (sp61)))
private theorem fact55 : ¬(PrespectralSpace (sp25)) :=
  propLogic38 _ _ _ fact45 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := (sp61)))
private theorem fact56 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic35 _ _ _ Shared02.fact208 («conditional_rule.sum-coherent» (X := (sp80)) (Y := (sp61)))
private theorem fact57 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact58 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact57 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact59 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact60 : ¬(TopologicalSpace.NoetherianSpace (sp80)) :=
  propLogic26 _ _ fact59 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact61 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic38 _ _ _ fact60 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := (sp61)))
private theorem fact62 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic38 _ _ _ fact44 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := (sp61)))
private theorem fact63 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact64 : ¬(Finite (sp80)) :=
  propLogic27 _ _ fact63 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact65 : ¬(Finite (sp25)) :=
  propLogic38 _ _ _ fact64 («conditional_rule.sum-finite» (X := (sp80)) (Y := (sp61)))
private theorem fact66 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact67 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact66 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact68 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact67 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact69 : ¬(Countable (sp80)) :=
  propLogic27 _ _ fact68 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact70 : ¬(Countable (sp25)) :=
  propLogic38 _ _ _ fact69 («conditional_rule.sum-countable» (X := (sp80)) (Y := (sp61)))
private theorem fact71 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact72 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact73 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic42 _ _ _ fact71 fact72 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact74 : ¬(FirstCountableTopology (sp80)) :=
  propLogic165 _ _ _ Shared03.fact672 fact73 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact75 : ¬(FirstCountableTopology (sp25)) :=
  propLogic38 _ _ _ fact74 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := (sp61)))
private theorem fact76 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact67 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact77 : ¬(SecondCountableTopology (sp80)) :=
  propLogic26 _ _ fact76 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact78 : ¬(SecondCountableTopology (sp25)) :=
  propLogic38 _ _ _ fact77 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := (sp61)))
private theorem fact79 : ¬(BaireSpace (sp61)) :=
  have _h149 : Nonempty (sp81) := condition24
  have _h150 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic80 _ _ _ _ _ _ _ Shared03.fact1076 («conditional_rule.product-baire-transfers» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact80 : ¬(BaireSpace (sp25)) :=
  propLogic35 _ _ _ fact79 («conditional_rule.sum-baire» (X := (sp80)) (Y := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition81 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h156 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h156
private theorem fact82 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h155 : Nonempty (sp81) := condition24
  have _h157 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition81
  propLogic93 _ _ _ Shared03.fact961 («conditional_rule.product-kc-space-factors» (X := (sp81)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact83 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic46 _ _ _ fact82 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact84 : ¬(T2Space (sp53)) :=
  have _h162 : Nonempty (sp81) := condition24
  have _h163 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition81
  propLogic35 _ _ _ Shared03.fact967 («conditional_rule.product-t2» (X := (sp81)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact85 : ¬(T2Space (sp20)) :=
  propLogic46 _ _ _ fact84 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact86 : LocallyCompactSpace (sp53) :=
  propLogic92 _ _ _ Shared03.fact400 Shared03.fact94 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp81)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact87 : LocallyCompactSpace (sp20) :=
  propLogic48 _ _ _ Shared03.fact398 fact86 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact88 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h172 : Nonempty (sp81) := condition24
  have _h173 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition81
  propLogic35 _ _ _ Shared03.fact970 («conditional_rule.product-zero-dimensional» (X := (sp81)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact89 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic46 _ _ _ fact88 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact90 : ¬(BaireSpace (sp53)) :=
  have _h178 : Nonempty (sp81) := condition24
  have _h179 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition81
  propLogic121 _ _ _ _ _ _ _ Shared03.fact953 («conditional_rule.product-baire-transfers» (X := (sp81)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact91 : ¬(BaireSpace (sp20)) :=
  propLogic46 _ _ _ fact90 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact92 : TopologyByExample.TDSpace (sp53) :=
  propLogic92 _ _ _ Shared03.fact651 Shared03.fact131 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp81)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact93 : T1Space (sp53) :=
  propLogic92 _ _ _ Shared03.fact416 Shared03.fact106 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp81)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact94 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact95 : T1Space TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact94 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact96 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact97 : TopologyByExample.TDSpace (sp74) :=
  propLogic79 _ _ _ Shared00.fact80 fact96 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact98 : T1Space (sp74) :=
  propLogic79 _ _ _ Shared00.fact69 fact95 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact99 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact94 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact100 : TopologyByExample.KCSpace (sp74) :=
  propLogic79 _ _ _ Shared00.fact63 fact99 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact101 : T2Space (sp74) :=
  propLogic79 _ _ _ Shared00.fact62 fact94 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact102 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact103 : TopologyByExample.DSpace (sp74) :=
  propLogic79 _ _ _ Shared00.fact77 fact102 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact104 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic13 _ _ fact99 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact105 : TopologyByExample.WellFilteredSpace (sp74) :=
  propLogic79 _ _ _ Shared00.fact82 fact104 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact106 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact94 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact107 : TopologyByExample.SoberSpace (sp74) :=
  propLogic79 _ _ _ Shared00.fact75 fact106 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact108 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic34 _ _ _ Shared00.fact52 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact109 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic34 _ _ _ Shared00.fact81 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact110 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic34 _ _ _ Shared00.fact56 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact111 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic34 _ _ _ Shared00.fact55 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact112 : ¬(TopologyByExample.CoreCompactSpace (sp74)) :=
  propLogic34 _ _ _ Shared00.fact76 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact113 : ¬(CompactSpace (sp74)) :=
  propLogic34 _ _ _ Shared00.fact72 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact114 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic34 _ _ _ Shared00.fact73 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact115 : ¬(PrespectralSpace (sp74)) :=
  propLogic34 _ _ _ Shared00.fact74 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact116 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact117 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic79 _ _ _ Shared00.fact64 fact116 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact118 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic34 _ _ _ Shared00.fact79 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact119 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact120 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact119 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact121 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact120 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact122 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact121 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp74)) :=
  propLogic41 _ _ _ fact122 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact124 : ¬(Finite (sp74)) :=
  propLogic34 _ _ _ Shared00.fact78 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact125 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact126 : Countable (sp74) :=
  propLogic79 _ _ _ Shared00.fact53 fact125 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact127 : ¬(FirstCountableTopology (sp74)) :=
  propLogic34 _ _ _ Shared00.fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact128 : ¬(SecondCountableTopology (sp74)) :=
  propLogic34 _ _ _ Shared00.fact54 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact129 : TopologyByExample.LocallyCountableSpace TopologyByExample.KirchSpace :=
  propLogic13 _ _ fact125 (fun _ ↦ «conditional_rule.countable-implies-locally-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact130 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition131 : Nonempty TopologyByExample.KirchSpace := by
  have h254 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h254
private theorem fact132 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h255 : Nonempty TopologyByExample.KirchSpace := condition131
  propLogic25 _ _ _ _ fact95 fact129 fact130 (fun _ _ _ ↦ «conditional_rule.baire-locally-countable-t1-implies-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact133 : ¬(BaireSpace (sp74)) :=
  propLogic41 _ _ _ fact132 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact134 : T0Space TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact135 : T0Space (sp74) :=
  propLogic79 _ _ _ Shared00.fact60 fact134 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact136 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic35 _ _ _ Shared02.fact1289 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact137 : ¬(T1Space (sp30)) :=
  propLogic35 _ _ _ Shared02.fact1292 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact138 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic35 _ _ _ Shared02.fact1285 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact139 : ¬(T2Space (sp30)) :=
  propLogic35 _ _ _ Shared02.fact1293 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact140 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic35 _ _ _ Shared02.fact1283 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact141 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic35 _ _ _ Shared02.fact1294 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact142 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic35 _ _ _ Shared02.fact1287 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact143 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic38 _ _ _ Shared03.fact683 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact144 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic38 _ _ _ Shared03.fact711 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact145 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic38 _ _ _ Shared03.fact690 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact146 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic38 _ _ _ Shared03.fact698 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact147 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic36 _ _ _ Shared03.fact703 Shared02.fact1282 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact148 : ¬(CompactSpace (sp30)) :=
  propLogic38 _ _ _ Shared03.fact700 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact149 : LocallyCompactSpace (sp30) :=
  propLogic36 _ _ _ Shared03.fact702 Shared02.fact1286 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact150 : ¬(PrespectralSpace (sp30)) :=
  propLogic38 _ _ _ Shared03.fact689 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact151 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic35 _ _ _ Shared02.fact1278 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact152 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic38 _ _ _ Shared03.fact710 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact153 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic38 _ _ _ Shared03.fact688 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact154 : ¬(Finite (sp30)) :=
  propLogic38 _ _ _ Shared03.fact708 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact155 : ¬(Countable (sp30)) :=
  propLogic38 _ _ _ Shared03.fact706 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact156 : FirstCountableTopology (sp30) :=
  propLogic36 _ _ _ Shared03.fact709 Shared02.fact1284 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact157 : ¬(SecondCountableTopology (sp30)) :=
  propLogic38 _ _ _ Shared03.fact712 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact158 : ¬(BaireSpace (sp30)) :=
  propLogic35 _ _ _ Shared02.fact1277 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact159 : T0Space (sp30) :=
  propLogic36 _ _ _ Shared03.fact713 Shared02.fact1290 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact160 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic35 _ _ _ Shared01.fact1307 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact161 : ¬(T2Space (sp46)) :=
  propLogic35 _ _ _ Shared01.fact1318 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact162 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic35 _ _ _ Shared02.fact331 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact163 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic35 _ _ _ Shared02.fact322 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact164 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic38 _ _ _ Shared03.fact683 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact165 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic38 _ _ _ Shared03.fact711 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact166 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic38 _ _ _ Shared03.fact690 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact167 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic38 _ _ _ Shared03.fact698 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact168 : ¬(CompactSpace (sp46)) :=
  propLogic38 _ _ _ Shared03.fact700 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact169 : LocallyCompactSpace (sp46) :=
  propLogic36 _ _ _ Shared03.fact702 Shared01.fact1308 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact170 : ¬(PrespectralSpace (sp46)) :=
  propLogic38 _ _ _ Shared03.fact689 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact171 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic35 _ _ _ Shared02.fact284 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact172 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic38 _ _ _ Shared03.fact710 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact173 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic38 _ _ _ Shared03.fact688 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact174 : ¬(Finite (sp46)) :=
  propLogic38 _ _ _ Shared03.fact708 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact175 : ¬(BaireSpace (sp46)) :=
  propLogic35 _ _ _ Shared01.fact1288 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact176 : TopologyByExample.TDSpace (sp40) :=
  propLogic48 _ _ _ Shared03.fact697 Shared01.fact1120 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact177 : ¬(T1Space (sp40)) :=
  propLogic46 _ _ _ Shared01.fact1123 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact178 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact1110 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact179 : ¬(T2Space (sp40)) :=
  propLogic46 _ _ _ Shared01.fact1124 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact180 : TopologyByExample.DSpace (sp40) :=
  propLogic48 _ _ _ Shared03.fact707 Shared01.fact1106 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact181 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact1125 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact182 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact1117 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact183 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic44 _ _ _ Shared03.fact683 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact184 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact711 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact185 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact690 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact186 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact698 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact187 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic48 _ _ _ Shared03.fact703 Shared01.fact1102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact188 : ¬(CompactSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact700 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact189 : LocallyCompactSpace (sp40) :=
  propLogic48 _ _ _ Shared03.fact702 Shared01.fact1111 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact190 : ¬(PrespectralSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact689 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact191 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact1096 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact192 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact710 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact193 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact688 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact194 : ¬(Finite (sp40)) :=
  propLogic44 _ _ _ Shared03.fact708 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact195 : ¬(Countable (sp40)) :=
  propLogic44 _ _ _ Shared03.fact706 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact196 : FirstCountableTopology (sp40) :=
  propLogic48 _ _ _ Shared03.fact709 Shared01.fact1109 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact197 : ¬(SecondCountableTopology (sp40)) :=
  propLogic44 _ _ _ Shared03.fact712 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact198 : ¬(BaireSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact1093 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact199 : T0Space (sp40) :=
  propLogic48 _ _ _ Shared03.fact713 Shared01.fact1121 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact200 : TopologyByExample.TDSpace (sp47) :=
  propLogic48 _ _ _ Shared03.fact697 Shared02.fact1129 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact201 : T1Space (sp47) :=
  propLogic48 _ _ _ Shared03.fact679 Shared02.fact1131 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact202 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact1123 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact203 : ¬(T2Space (sp47)) :=
  propLogic46 _ _ _ Shared02.fact1132 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact204 : TopologyByExample.DSpace (sp47) :=
  propLogic48 _ _ _ Shared03.fact707 Shared02.fact1120 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact205 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact1133 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact206 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact1128 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact207 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic44 _ _ _ Shared03.fact683 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact208 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic44 _ _ _ Shared03.fact711 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact209 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic44 _ _ _ Shared03.fact690 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact210 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic44 _ _ _ Shared03.fact698 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact211 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic48 _ _ _ Shared03.fact703 Shared02.fact1118 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact212 : ¬(CompactSpace (sp47)) :=
  propLogic44 _ _ _ Shared03.fact700 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact213 : LocallyCompactSpace (sp47) :=
  propLogic48 _ _ _ Shared03.fact702 Shared02.fact1124 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact214 : ¬(PrespectralSpace (sp47)) :=
  propLogic44 _ _ _ Shared03.fact689 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact215 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact1114 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact216 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic44 _ _ _ Shared03.fact710 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact217 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic44 _ _ _ Shared03.fact688 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact218 : ¬(Finite (sp47)) :=
  propLogic44 _ _ _ Shared03.fact708 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact219 : ¬(Countable (sp47)) :=
  propLogic44 _ _ _ Shared03.fact706 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact220 : FirstCountableTopology (sp47) :=
  propLogic48 _ _ _ Shared03.fact709 Shared02.fact1122 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact221 : ¬(SecondCountableTopology (sp47)) :=
  propLogic44 _ _ _ Shared03.fact712 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact222 : ¬(BaireSpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact1112 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact223 : T0Space (sp47) :=
  propLogic48 _ _ _ Shared03.fact713 Shared02.fact1130 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact224 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic2 _ _ fact136 («conditional_rule.open-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition225 : Nonempty TopologyByExample.LongRay := by
  have h442 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition226 : Nonempty (sp30) := by
  have h443 : Nonempty TopologyByExample.LongRay := condition225
  let : Nonempty TopologyByExample.LongRay := h443
  have h441 : Nonempty (sp30) := inferInstance
  exact h441
private theorem fact227 : ¬(T1Space (sp9)) :=
  have _h444 : Nonempty (sp30) := condition226
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (sp30)))
private theorem fact228 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h447 : Nonempty (sp30) := condition226
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (sp30)))
private theorem fact229 : ¬(T2Space (sp9)) :=
  have _h450 : Nonempty (sp30) := condition226
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (sp30)))
private theorem fact230 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic2 _ _ fact140 («conditional_rule.open-extension-d-space» (X := (sp30)))
private theorem fact231 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic2 _ _ fact141 («conditional_rule.open-extension-well-filtered» (X := (sp30)))
private theorem fact232 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic2 _ _ fact142 («conditional_rule.open-extension-sober» (X := (sp30)))
private theorem fact233 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic2 _ _ fact143 («conditional_rule.open-extension-alexandrov» (X := (sp30)))
private theorem fact234 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic2 _ _ fact144 («conditional_rule.open-extension-scott» (X := (sp30)))
private theorem fact235 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic2 _ _ fact145 («conditional_rule.open-extension-b-space» (X := (sp30)))
private theorem fact236 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic2 _ _ fact146 («conditional_rule.open-extension-c-space» (X := (sp30)))
private theorem fact237 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic0 _ _ fact147 («conditional_rule.open-extension-core-compact» (X := (sp30)))
private theorem fact238 : CompactSpace (sp9) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp30)))
private theorem fact239 : LocallyCompactSpace (sp9) :=
  propLogic0 _ _ fact149 («conditional_rule.open-extension-locally-compact» (X := (sp30)))
private theorem fact240 : ¬(PrespectralSpace (sp9)) :=
  propLogic2 _ _ fact150 («conditional_rule.open-extension-compact-open-basis» (X := (sp30)))
private theorem fact241 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic2 _ _ fact151 («conditional_rule.open-extension-coherent» (X := (sp30)))
private theorem fact242 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic2 _ _ fact152 («conditional_rule.open-extension-noetherian» (X := (sp30)))
private theorem fact243 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h479 : Nonempty (sp30) := condition226
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact244 : ¬(Finite (sp9)) :=
  propLogic2 _ _ fact154 («conditional_rule.open-extension-finite» (X := (sp30)))
private theorem fact245 : ¬(Countable (sp9)) :=
  propLogic2 _ _ fact155 («conditional_rule.open-extension-countable» (X := (sp30)))
private theorem fact246 : FirstCountableTopology (sp9) :=
  propLogic0 _ _ fact156 («conditional_rule.open-extension-first-countable» (X := (sp30)))
private theorem fact247 : ¬(SecondCountableTopology (sp9)) :=
  propLogic2 _ _ fact157 («conditional_rule.open-extension-second-countable» (X := (sp30)))
private theorem fact248 : ¬(BaireSpace (sp9)) :=
  propLogic2 _ _ fact158 («conditional_rule.open-extension-baire» (X := (sp30)))
private theorem fact249 : T0Space (sp9) :=
  propLogic0 _ _ fact159 («conditional_rule.open-extension-t0» (X := (sp30)))
private theorem fact250 : ¬(TopologyByExample.TDSpace (sp73)) :=
  propLogic41 _ _ _ Shared03.fact1864 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact251 : ¬(T1Space (sp73)) :=
  propLogic41 _ _ _ Shared02.fact1291 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact252 : ¬(TopologyByExample.KCSpace (sp73)) :=
  propLogic41 _ _ _ Shared00.fact1308 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact253 : ¬(T2Space (sp73)) :=
  propLogic41 _ _ _ Shared00.fact1313 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact254 : ¬(TopologyByExample.DSpace (sp73)) :=
  propLogic41 _ _ _ Shared03.fact1871 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact255 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  propLogic41 _ _ _ Shared03.fact1877 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact256 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic41 _ _ _ Shared03.fact1878 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact257 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic34 _ _ _ Shared03.fact683 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact258 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic34 _ _ _ Shared03.fact711 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact259 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic34 _ _ _ Shared03.fact690 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact260 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic34 _ _ _ Shared03.fact698 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact261 : TopologyByExample.CoreCompactSpace (sp73) :=
  propLogic79 _ _ _ Shared03.fact703 Shared03.fact1842 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact262 : ¬(CompactSpace (sp73)) :=
  propLogic34 _ _ _ Shared03.fact700 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact263 : LocallyCompactSpace (sp73) :=
  propLogic79 _ _ _ Shared03.fact702 Shared03.fact1841 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact264 : ¬(PrespectralSpace (sp73)) :=
  propLogic34 _ _ _ Shared03.fact689 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact265 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic79 _ _ _ Shared03.fact699 Shared02.fact898 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact266 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic34 _ _ _ Shared03.fact710 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact267 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic34 _ _ _ Shared03.fact688 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact268 : ¬(Finite (sp73)) :=
  propLogic34 _ _ _ Shared03.fact708 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact269 : ¬(Countable (sp73)) :=
  propLogic34 _ _ _ Shared03.fact706 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact270 : FirstCountableTopology (sp73) :=
  propLogic79 _ _ _ Shared03.fact709 Shared03.fact1851 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact271 : ¬(SecondCountableTopology (sp73)) :=
  propLogic34 _ _ _ Shared03.fact712 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact272 : ¬(BaireSpace (sp73)) :=
  propLogic41 _ _ _ Shared02.fact1275 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact273 : T0Space (sp73) :=
  propLogic79 _ _ _ Shared03.fact713 Shared03.fact1825 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact274 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic46 _ _ _ Shared03.fact1155 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact275 : ¬(T1Space (sp52)) :=
  propLogic46 _ _ _ Shared03.fact1158 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact276 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic46 _ _ _ Shared03.fact1149 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact277 : ¬(T2Space (sp52)) :=
  propLogic46 _ _ _ Shared03.fact1159 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact278 : TopologyByExample.DSpace (sp52) :=
  propLogic48 _ _ _ Shared03.fact707 Shared03.fact1142 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact279 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic46 _ _ _ Shared03.fact1160 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact280 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic46 _ _ _ Shared03.fact1154 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact281 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic44 _ _ _ Shared03.fact683 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact282 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic44 _ _ _ Shared03.fact711 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact283 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic44 _ _ _ Shared03.fact690 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact284 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic44 _ _ _ Shared03.fact698 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact285 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic48 _ _ _ Shared03.fact703 Shared03.fact1140 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact286 : ¬(CompactSpace (sp52)) :=
  propLogic44 _ _ _ Shared03.fact700 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact287 : LocallyCompactSpace (sp52) :=
  propLogic48 _ _ _ Shared03.fact702 Shared03.fact1150 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact288 : ¬(PrespectralSpace (sp52)) :=
  propLogic44 _ _ _ Shared03.fact689 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact289 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic48 _ _ _ Shared03.fact699 Shared03.fact1137 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact290 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic44 _ _ _ Shared03.fact710 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact291 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic44 _ _ _ Shared03.fact688 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact292 : ¬(Finite (sp52)) :=
  propLogic44 _ _ _ Shared03.fact708 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact293 : ¬(Countable (sp52)) :=
  propLogic44 _ _ _ Shared03.fact706 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact294 : FirstCountableTopology (sp52) :=
  propLogic48 _ _ _ Shared03.fact709 Shared03.fact1147 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact295 : ¬(SecondCountableTopology (sp52)) :=
  propLogic44 _ _ _ Shared03.fact712 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact296 : ¬(BaireSpace (sp52)) :=
  propLogic46 _ _ _ Shared03.fact1134 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact297 : T0Space (sp52) :=
  propLogic48 _ _ _ Shared03.fact713 Shared03.fact1156 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact298 : TopologyByExample.TDSpace (sp57) :=
  propLogic79 _ _ _ Shared03.fact697 Shared02.fact814 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact299 : ¬(T1Space (sp57)) :=
  propLogic41 _ _ _ Shared02.fact817 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact300 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic41 _ _ _ Shared02.fact807 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact301 : ¬(T2Space (sp57)) :=
  propLogic41 _ _ _ Shared02.fact818 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact302 : TopologyByExample.DSpace (sp57) :=
  propLogic79 _ _ _ Shared03.fact707 Shared02.fact799 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact303 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic41 _ _ _ Shared02.fact819 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact304 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic41 _ _ _ Shared02.fact812 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact305 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic34 _ _ _ Shared03.fact683 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact306 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic34 _ _ _ Shared03.fact711 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact307 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic34 _ _ _ Shared03.fact690 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact308 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic34 _ _ _ Shared03.fact698 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact309 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic79 _ _ _ Shared03.fact703 Shared02.fact797 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact310 : ¬(CompactSpace (sp57)) :=
  propLogic34 _ _ _ Shared03.fact700 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact311 : LocallyCompactSpace (sp57) :=
  propLogic79 _ _ _ Shared03.fact702 Shared02.fact808 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact312 : ¬(PrespectralSpace (sp57)) :=
  propLogic34 _ _ _ Shared03.fact689 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact313 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic79 _ _ _ Shared03.fact699 Shared02.fact792 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact314 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic34 _ _ _ Shared03.fact710 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact315 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic34 _ _ _ Shared03.fact688 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact316 : ¬(Finite (sp57)) :=
  propLogic34 _ _ _ Shared03.fact708 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact317 : ¬(Countable (sp57)) :=
  propLogic34 _ _ _ Shared03.fact706 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact318 : FirstCountableTopology (sp57) :=
  propLogic79 _ _ _ Shared03.fact709 Shared02.fact806 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact319 : ¬(SecondCountableTopology (sp57)) :=
  propLogic34 _ _ _ Shared03.fact712 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact320 : ¬(BaireSpace (sp57)) :=
  propLogic41 _ _ _ Shared02.fact788 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact321 : T0Space (sp57) :=
  propLogic79 _ _ _ Shared03.fact713 Shared02.fact816 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact322 : TopologyByExample.TDSpace (sp79) :=
  propLogic36 _ _ _ Shared03.fact697 Shared02.fact813 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact323 : T1Space (sp79) :=
  propLogic36 _ _ _ Shared03.fact679 Shared03.fact0 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact324 : ¬(TopologyByExample.KCSpace (sp79)) :=
  propLogic35 _ _ _ Shared03.fact1148 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact325 : ¬(T2Space (sp79)) :=
  propLogic35 _ _ _ Shared03.fact61 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact326 : TopologyByExample.DSpace (sp79) :=
  propLogic36 _ _ _ Shared03.fact707 Shared03.fact1128 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact327 : ¬(TopologyByExample.WellFilteredSpace (sp79)) :=
  propLogic35 _ _ _ Shared03.fact9 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact328 : ¬(TopologyByExample.SoberSpace (sp79)) :=
  propLogic35 _ _ _ Shared03.fact10 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact329 : ¬(AlexandrovDiscrete (sp79)) :=
  propLogic35 _ _ _ Shared03.fact1126 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact330 : ¬(TopologyByExample.ScottTopologySpace (sp79)) :=
  propLogic35 _ _ _ Shared03.fact1151 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact331 : ¬(TopologyByExample.BSpace (sp79)) :=
  propLogic35 _ _ _ Shared03.fact1130 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact332 : ¬(TopologyByExample.CSpace (sp79)) :=
  propLogic35 _ _ _ Shared03.fact1129 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact333 : TopologyByExample.CoreCompactSpace (sp79) :=
  propLogic36 _ _ _ Shared03.fact703 Shared03.fact33 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact334 : ¬(CompactSpace (sp79)) :=
  propLogic38 _ _ _ Shared03.fact700 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact335 : LocallyCompactSpace (sp79) :=
  propLogic36 _ _ _ Shared03.fact702 Shared03.fact32 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact336 : ¬(PrespectralSpace (sp79)) :=
  propLogic38 _ _ _ Shared03.fact689 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact337 : TopologyByExample.CoherentSpace (sp79) :=
  propLogic36 _ _ _ Shared03.fact699 Shared02.fact791 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact338 : ¬(TopologicalSpace.NoetherianSpace (sp79)) :=
  propLogic38 _ _ _ Shared03.fact710 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact339 : ¬(ZeroDimensionalSpace (sp79)) :=
  propLogic35 _ _ _ Shared03.fact26 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact340 : ¬(Finite (sp79)) :=
  propLogic35 _ _ _ Shared03.fact1145 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact341 : ¬(Countable (sp79)) :=
  propLogic38 _ _ _ Shared03.fact706 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact342 : FirstCountableTopology (sp79) :=
  propLogic36 _ _ _ Shared03.fact709 Shared03.fact48 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact343 : ¬(SecondCountableTopology (sp79)) :=
  propLogic38 _ _ _ Shared03.fact712 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact344 : ¬(BaireSpace (sp79)) :=
  propLogic35 _ _ _ Shared03.fact1133 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact345 : T0Space (sp79) :=
  propLogic36 _ _ _ Shared03.fact713 Shared03.fact43 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact346 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic2 _ _ fact250 («conditional_rule.open-extension-t-d» (X := (sp73)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition347 : Nonempty (sp73) := by
  have h689 : Nonempty TopologyByExample.LongRay := condition225
  let : Nonempty TopologyByExample.LongRay := h689
  have h688 : Nonempty (sp73) := inferInstance
  exact h688
private theorem fact348 : ¬(T1Space (sp44)) :=
  have _h690 : Nonempty (sp73) := condition347
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (sp73)))
private theorem fact349 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h693 : Nonempty (sp73) := condition347
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (sp73)))
private theorem fact350 : ¬(T2Space (sp44)) :=
  have _h696 : Nonempty (sp73) := condition347
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (sp73)))
private theorem fact351 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic2 _ _ fact254 («conditional_rule.open-extension-d-space» (X := (sp73)))
private theorem fact352 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic2 _ _ fact255 («conditional_rule.open-extension-well-filtered» (X := (sp73)))
private theorem fact353 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic2 _ _ fact256 («conditional_rule.open-extension-sober» (X := (sp73)))
private theorem fact354 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic2 _ _ fact257 («conditional_rule.open-extension-alexandrov» (X := (sp73)))
private theorem fact355 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic2 _ _ fact258 («conditional_rule.open-extension-scott» (X := (sp73)))
private theorem fact356 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic2 _ _ fact259 («conditional_rule.open-extension-b-space» (X := (sp73)))
private theorem fact357 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic2 _ _ fact260 («conditional_rule.open-extension-c-space» (X := (sp73)))
private theorem fact358 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic0 _ _ fact261 («conditional_rule.open-extension-core-compact» (X := (sp73)))
private theorem fact359 : CompactSpace (sp44) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp73)))
private theorem fact360 : LocallyCompactSpace (sp44) :=
  propLogic0 _ _ fact263 («conditional_rule.open-extension-locally-compact» (X := (sp73)))
private theorem fact361 : ¬(PrespectralSpace (sp44)) :=
  propLogic2 _ _ fact264 («conditional_rule.open-extension-compact-open-basis» (X := (sp73)))
private theorem fact362 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic0 _ _ fact265 («conditional_rule.open-extension-coherent» (X := (sp73)))
private theorem fact363 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic2 _ _ fact266 («conditional_rule.open-extension-noetherian» (X := (sp73)))
private theorem fact364 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h725 : Nonempty (sp73) := condition347
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact365 : ¬(Finite (sp44)) :=
  propLogic2 _ _ fact268 («conditional_rule.open-extension-finite» (X := (sp73)))
private theorem fact366 : ¬(Countable (sp44)) :=
  propLogic2 _ _ fact269 («conditional_rule.open-extension-countable» (X := (sp73)))
private theorem fact367 : FirstCountableTopology (sp44) :=
  propLogic0 _ _ fact270 («conditional_rule.open-extension-first-countable» (X := (sp73)))
private theorem fact368 : ¬(SecondCountableTopology (sp44)) :=
  propLogic2 _ _ fact271 («conditional_rule.open-extension-second-countable» (X := (sp73)))
private theorem fact369 : ¬(BaireSpace (sp44)) :=
  propLogic2 _ _ fact272 («conditional_rule.open-extension-baire» (X := (sp73)))
private theorem fact370 : T0Space (sp44) :=
  propLogic0 _ _ fact273 («conditional_rule.open-extension-t0» (X := (sp73)))
private theorem fact371 : TopologyByExample.TDSpace (sp58) :=
  propLogic0 _ _ fact322 («conditional_rule.open-extension-t-d» (X := (sp79)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition372 : Nonempty (sp79) := by
  have h743 : Nonempty TopologyByExample.LongRay := condition225
  let : Nonempty TopologyByExample.LongRay := h743
  have h742 : Nonempty (sp79) := inferInstance
  exact h742
private theorem fact373 : ¬(T1Space (sp58)) :=
  have _h744 : Nonempty (sp79) := condition372
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (sp79)))
private theorem fact374 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h747 : Nonempty (sp79) := condition372
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (sp79)))
private theorem fact375 : ¬(T2Space (sp58)) :=
  have _h750 : Nonempty (sp79) := condition372
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (sp79)))
private theorem fact376 : TopologyByExample.DSpace (sp58) :=
  propLogic0 _ _ fact326 («conditional_rule.open-extension-d-space» (X := (sp79)))
private theorem fact377 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic2 _ _ fact327 («conditional_rule.open-extension-well-filtered» (X := (sp79)))
private theorem fact378 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic2 _ _ fact328 («conditional_rule.open-extension-sober» (X := (sp79)))
private theorem fact379 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic2 _ _ fact329 («conditional_rule.open-extension-alexandrov» (X := (sp79)))
private theorem fact380 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic2 _ _ fact330 («conditional_rule.open-extension-scott» (X := (sp79)))
private theorem fact381 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic2 _ _ fact331 («conditional_rule.open-extension-b-space» (X := (sp79)))
private theorem fact382 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic2 _ _ fact332 («conditional_rule.open-extension-c-space» (X := (sp79)))
private theorem fact383 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic0 _ _ fact333 («conditional_rule.open-extension-core-compact» (X := (sp79)))
private theorem fact384 : CompactSpace (sp58) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp79)))
private theorem fact385 : LocallyCompactSpace (sp58) :=
  propLogic0 _ _ fact335 («conditional_rule.open-extension-locally-compact» (X := (sp79)))
private theorem fact386 : ¬(PrespectralSpace (sp58)) :=
  propLogic2 _ _ fact336 («conditional_rule.open-extension-compact-open-basis» (X := (sp79)))
private theorem fact387 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic0 _ _ fact337 («conditional_rule.open-extension-coherent» (X := (sp79)))
private theorem fact388 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic2 _ _ fact338 («conditional_rule.open-extension-noetherian» (X := (sp79)))
private theorem fact389 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h779 : Nonempty (sp79) := condition372
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp79)))
private theorem fact390 : ¬(Finite (sp58)) :=
  propLogic2 _ _ fact340 («conditional_rule.open-extension-finite» (X := (sp79)))
private theorem fact391 : ¬(Countable (sp58)) :=
  propLogic2 _ _ fact341 («conditional_rule.open-extension-countable» (X := (sp79)))
private theorem fact392 : FirstCountableTopology (sp58) :=
  propLogic0 _ _ fact342 («conditional_rule.open-extension-first-countable» (X := (sp79)))
private theorem fact393 : ¬(SecondCountableTopology (sp58)) :=
  propLogic2 _ _ fact343 («conditional_rule.open-extension-second-countable» (X := (sp79)))
private theorem fact394 : ¬(BaireSpace (sp58)) :=
  propLogic2 _ _ fact344 («conditional_rule.open-extension-baire» (X := (sp79)))
private theorem fact395 : T0Space (sp58) :=
  propLogic0 _ _ fact345 («conditional_rule.open-extension-t0» (X := (sp79)))
private theorem fact396 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h794 : Nonempty (sp81) := condition24
  have _h795 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic34 _ _ _ Shared03.fact661 («conditional_rule.product-zero-dimensional» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact397 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic44 _ _ _ Shared03.fact655 («conditional_rule.sum-kc-space» (X := (sp81)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact398 : ¬(T2Space (sp35)) :=
  propLogic44 _ _ _ Shared03.fact659 («conditional_rule.sum-t2» (X := (sp81)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact399 : LocallyCompactSpace (sp35) :=
  propLogic48 _ _ _ Shared03.fact400 Shared03.fact1150 («conditional_rule.sum-locally-compact» (X := (sp81)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact400 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic44 _ _ _ Shared03.fact661 («conditional_rule.sum-zero-dimensional» (X := (sp81)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact401 : ¬(BaireSpace (sp35)) :=
  propLogic46 _ _ _ Shared03.fact1134 («conditional_rule.sum-baire» (X := (sp81)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact402 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic44 _ _ _ Shared03.fact267 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact403 : ¬(T1Space (sp6)) :=
  propLogic44 _ _ _ Shared03.fact1157 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact404 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic44 _ _ _ Shared03.fact1327 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact405 : ¬(T2Space (sp6)) :=
  propLogic44 _ _ _ Shared03.fact1343 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact406 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic46 _ _ _ Shared00.fact992 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact407 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic46 _ _ _ fact406 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact408 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic46 _ _ _ Shared00.fact1012 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact409 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic46 _ _ _ fact408 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact410 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic46 _ _ _ Shared00.fact1006 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact411 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic46 _ _ _ fact410 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact412 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic44 _ _ _ Shared03.fact268 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact413 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic46 _ _ _ Shared00.fact1004 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact414 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic46 _ _ _ fact413 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact415 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic46 _ _ _ Shared00.fact982 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact416 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic46 _ _ _ fact415 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact417 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic46 _ _ _ Shared00.fact984 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact418 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic46 _ _ _ fact417 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact419 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic48 _ _ _ Shared03.fact300 Shared00.fact989 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact420 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic48 _ _ _ Shared03.fact297 fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact421 : ¬(CompactSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact289 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact422 : ¬(CompactSpace (sp6)) :=
  propLogic46 _ _ _ fact421 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact423 : LocallyCompactSpace (sp29) :=
  propLogic48 _ _ _ Shared03.fact299 Shared00.fact1000 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact424 : LocallyCompactSpace (sp6) :=
  propLogic48 _ _ _ Shared03.fact296 fact423 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact425 : PrespectralSpace (sp29) :=
  propLogic48 _ _ _ Shared03.fact1592 Shared00.fact988 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact426 : PrespectralSpace (sp6) :=
  propLogic48 _ _ _ Shared03.fact993 fact425 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact427 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic46 _ _ _ Shared00.fact985 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact428 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic46 _ _ _ fact427 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact337 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact430 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic46 _ _ _ fact429 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact431 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic44 _ _ _ Shared03.fact1348 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact432 : ¬(Finite (sp6)) :=
  propLogic44 _ _ _ Shared03.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact433 : ¬(Countable (sp29)) :=
  propLogic46 _ _ _ Shared00.fact991 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact434 : ¬(Countable (sp6)) :=
  propLogic46 _ _ _ fact433 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact435 : FirstCountableTopology (sp29) :=
  propLogic48 _ _ _ Shared03.fact1599 Shared00.fact997 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact436 : FirstCountableTopology (sp6) :=
  propLogic48 _ _ _ Shared03.fact1002 fact435 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact437 : SecondCountableTopology (sp29) :=
  propLogic48 _ _ _ Shared03.fact1616 Shared00.fact1005 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact438 : SecondCountableTopology (sp6) :=
  propLogic48 _ _ _ Shared03.fact1001 fact437 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact439 : ¬(BaireSpace (sp29)) :=
  propLogic46 _ _ _ Shared00.fact983 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact440 : ¬(BaireSpace (sp6)) :=
  propLogic46 _ _ _ fact439 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact441 : T0Space (sp29) :=
  propLogic48 _ _ _ Shared03.fact357 Shared00.fact1008 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact442 : T0Space (sp6) :=
  propLogic48 _ _ _ Shared03.fact266 fact441 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact443 : TopologyByExample.TDSpace (sp29) :=
  propLogic48 _ _ _ Shared02.fact754 Shared00.fact1007 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact444 : ¬(T1Space (sp29)) :=
  propLogic44 _ _ _ Shared03.fact1606 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact445 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact1608 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact446 : ¬(T2Space (sp29)) :=
  propLogic44 _ _ _ Shared03.fact1621 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact447 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic46 _ _ _ Shared00.fact979 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact448 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact1626 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact449 : ¬(Finite (sp29)) :=
  propLogic44 _ _ _ Shared03.fact1597 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic34 _ _ _ Shared03.fact1155 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact451 : ¬(T1Space (sp11)) :=
  propLogic34 _ _ _ Shared03.fact1158 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact452 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic34 _ _ _ Shared03.fact1149 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact453 : ¬(T2Space (sp11)) :=
  propLogic34 _ _ _ Shared03.fact1159 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact454 : TopologyByExample.DSpace (sp60) :=
  propLogic92 _ _ _ Shared03.fact1612 Shared03.fact997 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact455 : TopologyByExample.DSpace (sp11) :=
  propLogic79 _ _ _ Shared03.fact1142 fact454 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact456 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic34 _ _ _ Shared03.fact1160 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact457 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic34 _ _ _ Shared03.fact1154 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact458 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic34 _ _ _ Shared03.fact1127 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact459 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic34 _ _ _ Shared03.fact1152 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact460 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic34 _ _ _ Shared03.fact1131 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact461 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic34 _ _ _ Shared03.fact1135 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact462 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic92 _ _ _ Shared03.fact300 Shared03.fact995 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact463 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic79 _ _ _ Shared03.fact1140 fact462 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition464 : Nonempty TopologyByExample.KhalimskyLine := by
  have h933 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h933
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition465 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h935 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h935
private theorem fact466 : ¬(CompactSpace (sp60)) :=
  have _h934 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h936 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic38 _ _ _ Shared03.fact289 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact467 : ¬(CompactSpace (sp11)) :=
  propLogic41 _ _ _ fact466 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact468 : LocallyCompactSpace (sp60) :=
  propLogic92 _ _ _ Shared03.fact299 Shared03.fact982 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact469 : LocallyCompactSpace (sp11) :=
  propLogic79 _ _ _ Shared03.fact1150 fact468 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact470 : PrespectralSpace (sp60) :=
  propLogic92 _ _ _ Shared03.fact1592 Shared03.fact981 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact471 : PrespectralSpace (sp11) :=
  propLogic79 _ _ _ Shared03.fact1139 fact470 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact472 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h949 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h950 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic91 _ _ _ _ _ Shared03.fact988 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact473 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic41 _ _ _ fact472 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact474 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h955 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h956 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic35 _ _ _ Shared02.fact41 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact475 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic41 _ _ _ fact474 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact476 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic34 _ _ _ Shared03.fact1161 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact477 : ¬(Finite (sp11)) :=
  propLogic34 _ _ _ Shared03.fact1146 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact478 : ¬(Countable (sp60)) :=
  have _h965 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h966 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic35 _ _ _ Shared02.fact35 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact479 : ¬(Countable (sp11)) :=
  propLogic41 _ _ _ fact478 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact480 : FirstCountableTopology (sp60) :=
  propLogic92 _ _ _ Shared03.fact1599 Shared03.fact1000 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact481 : FirstCountableTopology (sp11) :=
  propLogic79 _ _ _ Shared03.fact1147 fact480 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact482 : SecondCountableTopology (sp60) :=
  propLogic92 _ _ _ Shared03.fact1616 Shared03.fact999 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact483 : SecondCountableTopology (sp11) :=
  propLogic79 _ _ _ Shared03.fact1153 fact482 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact484 : ¬(BaireSpace (sp11)) :=
  propLogic34 _ _ _ Shared03.fact1134 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact485 : T0Space (sp60) :=
  propLogic92 _ _ _ Shared03.fact357 Shared03.fact1009 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact486 : T0Space (sp11) :=
  propLogic79 _ _ _ Shared03.fact1156 fact485 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact487 : TopologyByExample.TDSpace (sp38) :=
  propLogic48 _ _ _ Shared02.fact754 Shared02.fact1129 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact488 : ¬(T1Space (sp38)) :=
  propLogic44 _ _ _ Shared03.fact1606 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact489 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic44 _ _ _ Shared03.fact1608 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact490 : ¬(T2Space (sp38)) :=
  propLogic44 _ _ _ Shared03.fact1621 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact491 : TopologyByExample.DSpace (sp38) :=
  propLogic48 _ _ _ Shared03.fact1612 Shared02.fact1120 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact492 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact1133 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact493 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact1128 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact494 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic46 _ _ _ Shared02.fact1110 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact495 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact1126 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact496 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact1111 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact497 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact1113 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact498 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic48 _ _ _ Shared03.fact300 Shared02.fact1118 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact499 : ¬(CompactSpace (sp38)) :=
  propLogic44 _ _ _ Shared03.fact289 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact500 : LocallyCompactSpace (sp38) :=
  propLogic48 _ _ _ Shared03.fact299 Shared02.fact1124 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact501 : PrespectralSpace (sp38) :=
  propLogic48 _ _ _ Shared03.fact1592 Shared02.fact1117 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact502 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact1114 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact503 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic44 _ _ _ Shared03.fact337 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact504 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic44 _ _ _ Shared03.fact1626 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact505 : ¬(Finite (sp38)) :=
  propLogic44 _ _ _ Shared03.fact1597 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact506 : ¬(Countable (sp38)) :=
  propLogic46 _ _ _ Shared02.fact1119 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact507 : FirstCountableTopology (sp38) :=
  propLogic48 _ _ _ Shared03.fact1599 Shared02.fact1122 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact508 : SecondCountableTopology (sp38) :=
  propLogic48 _ _ _ Shared03.fact1616 Shared02.fact1127 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact509 : ¬(BaireSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact1112 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact510 : T0Space (sp38) :=
  propLogic48 _ _ _ Shared03.fact357 Shared02.fact1130 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact511 : TopologyByExample.TDSpace (sp71) :=
  propLogic79 _ _ _ Shared01.fact680 Shared03.fact209 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact512 : ¬(T1Space (sp71)) :=
  propLogic41 _ _ _ Shared03.fact964 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact513 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic41 _ _ _ Shared03.fact1407 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact514 : ¬(T2Space (sp71)) :=
  propLogic41 _ _ _ Shared03.fact1410 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact515 : ¬(TopologyByExample.DSpace (sp71)) :=
  propLogic41 _ _ _ Shared03.fact181 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact516 : ¬(TopologyByExample.WellFilteredSpace (sp71)) :=
  propLogic41 _ _ _ Shared03.fact205 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact517 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  propLogic41 _ _ _ Shared03.fact206 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact518 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic34 _ _ _ Shared01.fact653 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact519 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic34 _ _ _ Shared01.fact681 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact520 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic34 _ _ _ Shared01.fact659 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact521 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic34 _ _ _ Shared01.fact658 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact522 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  propLogic34 _ _ _ Shared01.fact670 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact523 : ¬(CompactSpace (sp71)) :=
  propLogic34 _ _ _ Shared01.fact665 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact524 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic34 _ _ _ Shared01.fact657 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact525 : ¬(PrespectralSpace (sp71)) :=
  propLogic34 _ _ _ Shared01.fact666 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact526 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic79 _ _ _ Shared01.fact662 Shared03.fact1589 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact527 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic34 _ _ _ Shared01.fact679 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact528 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic34 _ _ _ Shared01.fact684 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact529 : ¬(Finite (sp71)) :=
  propLogic34 _ _ _ Shared01.fact676 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact530 : ¬(Countable (sp71)) :=
  propLogic34 _ _ _ Shared01.fact673 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact531 : FirstCountableTopology (sp71) :=
  propLogic79 _ _ _ Shared01.fact678 Shared03.fact188 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact532 : SecondCountableTopology (sp71) :=
  propLogic79 _ _ _ Shared01.fact677 Shared03.fact201 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact533 : ¬(BaireSpace (sp71)) :=
  propLogic41 _ _ _ Shared03.fact1076 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact534 : T0Space (sp71) :=
  propLogic79 _ _ _ Shared01.fact682 Shared03.fact204 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact535 : TopologyByExample.TDSpace (sp43) :=
  propLogic0 _ _ fact511 («conditional_rule.open-extension-t-d» (X := (sp71)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition536 : Nonempty TopologyByExample.KTopology := by
  have h1083 : Nonempty TopologyByExample.KTopology := inferInstance
  exact h1083
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition537 : Nonempty (sp71) := by
  have h1084 : Nonempty TopologyByExample.KTopology := condition536
  let : Nonempty TopologyByExample.KTopology := h1084
  have h1082 : Nonempty (sp71) := inferInstance
  exact h1082
private theorem fact538 : ¬(T1Space (sp43)) :=
  have _h1085 : Nonempty (sp71) := condition537
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (sp71)))
private theorem fact539 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h1088 : Nonempty (sp71) := condition537
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (sp71)))
private theorem fact540 : ¬(T2Space (sp43)) :=
  have _h1091 : Nonempty (sp71) := condition537
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (sp71)))
private theorem fact541 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic2 _ _ fact515 («conditional_rule.open-extension-d-space» (X := (sp71)))
private theorem fact542 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic2 _ _ fact516 («conditional_rule.open-extension-well-filtered» (X := (sp71)))
private theorem fact543 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic2 _ _ fact517 («conditional_rule.open-extension-sober» (X := (sp71)))
private theorem fact544 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic2 _ _ fact518 («conditional_rule.open-extension-alexandrov» (X := (sp71)))
private theorem fact545 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic2 _ _ fact519 («conditional_rule.open-extension-scott» (X := (sp71)))
private theorem fact546 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic2 _ _ fact520 («conditional_rule.open-extension-b-space» (X := (sp71)))
private theorem fact547 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic2 _ _ fact521 («conditional_rule.open-extension-c-space» (X := (sp71)))
private theorem fact548 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic2 _ _ fact522 («conditional_rule.open-extension-core-compact» (X := (sp71)))
private theorem fact549 : CompactSpace (sp43) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp71)))
private theorem fact550 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic2 _ _ fact524 («conditional_rule.open-extension-locally-compact» (X := (sp71)))
private theorem fact551 : ¬(PrespectralSpace (sp43)) :=
  propLogic2 _ _ fact525 («conditional_rule.open-extension-compact-open-basis» (X := (sp71)))
private theorem fact552 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic0 _ _ fact526 («conditional_rule.open-extension-coherent» (X := (sp71)))
private theorem fact553 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic2 _ _ fact527 («conditional_rule.open-extension-noetherian» (X := (sp71)))
private theorem fact554 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h1120 : Nonempty (sp71) := condition537
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact555 : ¬(Finite (sp43)) :=
  propLogic2 _ _ fact529 («conditional_rule.open-extension-finite» (X := (sp71)))
private theorem fact556 : ¬(Countable (sp43)) :=
  propLogic2 _ _ fact530 («conditional_rule.open-extension-countable» (X := (sp71)))
private theorem fact557 : FirstCountableTopology (sp43) :=
  propLogic0 _ _ fact531 («conditional_rule.open-extension-first-countable» (X := (sp71)))
private theorem fact558 : SecondCountableTopology (sp43) :=
  propLogic0 _ _ fact532 («conditional_rule.open-extension-second-countable» (X := (sp71)))
private theorem fact559 : ¬(BaireSpace (sp43)) :=
  propLogic2 _ _ fact533 («conditional_rule.open-extension-baire» (X := (sp71)))
private theorem fact560 : T0Space (sp43) :=
  propLogic0 _ _ fact534 («conditional_rule.open-extension-t0» (X := (sp71)))
private theorem fact561 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact562 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KirchSpace) := TopologyByExample.ArithProgSpace.not_fixedPointProperty
private theorem fact563 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1137 : Nonempty TopologyByExample.KirchSpace := condition131
  propLogic1 _ _ fact562 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.KirchSpace)))
private theorem fact564 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic42 _ _ _ fact561 fact563 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact565 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic3 _ _ _ fact95 fact564 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact566 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact567 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic40 _ _ _ fact94 fact120 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact568 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact567 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact569 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic57 _ _ _ _ fact125 fact566 fact568 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact570 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact568 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact571 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact570 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact572 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic22 _ _ _ fact106 fact568 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact573 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic169 _ _ _ _ fact566 fact94 fact120 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact574 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact573 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact575 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact568 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact576 : ¬(TopologyByExample.CountableEndomorphisms TopologyByExample.KirchSpace) := TopologyByExample.MoreEndomorphisms.kirch
private theorem fact577 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact576 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.KirchSpace)))
private theorem fact578 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic24 _ _ _ fact99 fact577 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.KirchSpace)))
private theorem fact579 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic16 _ _ _ fact125 fact566 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact580 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic44 _ _ _ Shared03.fact267 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact581 : ¬(T1Space (sp15)) :=
  propLogic44 _ _ _ Shared03.fact1157 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact582 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic44 _ _ _ Shared03.fact1327 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact583 : ¬(T2Space (sp15)) :=
  propLogic44 _ _ _ Shared03.fact1343 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact584 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic46 _ _ _ Shared00.fact1066 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact585 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic46 _ _ _ fact584 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact586 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic46 _ _ _ Shared00.fact1075 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact587 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic46 _ _ _ fact586 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact588 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic46 _ _ _ Shared00.fact1071 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact589 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic46 _ _ _ fact588 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact590 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic44 _ _ _ Shared03.fact268 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact591 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic46 _ _ _ Shared00.fact1069 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact592 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic46 _ _ _ fact591 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact593 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic46 _ _ _ Shared00.fact1055 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact594 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic46 _ _ _ fact593 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact595 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic46 _ _ _ Shared00.fact1059 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact596 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic46 _ _ _ fact595 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact597 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic48 _ _ _ Shared03.fact300 Shared00.fact1064 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact598 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic48 _ _ _ Shared03.fact297 fact597 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact599 : ¬(CompactSpace (sp48)) :=
  propLogic44 _ _ _ Shared03.fact289 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact600 : ¬(CompactSpace (sp15)) :=
  propLogic46 _ _ _ fact599 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact601 : LocallyCompactSpace (sp48) :=
  propLogic48 _ _ _ Shared03.fact299 Shared00.fact1068 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact602 : LocallyCompactSpace (sp15) :=
  propLogic48 _ _ _ Shared03.fact296 fact601 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact603 : PrespectralSpace (sp48) :=
  propLogic48 _ _ _ Shared03.fact1592 Shared00.fact1063 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact604 : PrespectralSpace (sp15) :=
  propLogic48 _ _ _ Shared03.fact993 fact603 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact605 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic48 _ _ _ Shared03.fact1588 Shared00.fact1061 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact606 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic48 _ _ _ Shared03.fact917 fact605 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact607 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic44 _ _ _ Shared03.fact337 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact608 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic46 _ _ _ fact607 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact609 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic44 _ _ _ Shared03.fact1348 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact610 : ¬(Finite (sp15)) :=
  propLogic44 _ _ _ Shared03.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact611 : Countable (sp48) :=
  propLogic48 _ _ _ Shared03.fact310 Shared00.fact1065 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact612 : Countable (sp15) :=
  propLogic48 _ _ _ Shared03.fact309 fact611 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact613 : FirstCountableTopology (sp48) :=
  propLogic48 _ _ _ Shared03.fact1599 Shared00.fact1067 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact614 : FirstCountableTopology (sp15) :=
  propLogic48 _ _ _ Shared03.fact1002 fact613 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact615 : SecondCountableTopology (sp48) :=
  propLogic48 _ _ _ Shared03.fact1616 Shared00.fact1070 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact616 : SecondCountableTopology (sp15) :=
  propLogic48 _ _ _ Shared03.fact1001 fact615 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact617 : ¬(BaireSpace (sp48)) :=
  propLogic46 _ _ _ Shared00.fact1058 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact618 : ¬(BaireSpace (sp15)) :=
  propLogic46 _ _ _ fact617 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact619 : T0Space (sp48) :=
  propLogic48 _ _ _ Shared03.fact357 Shared00.fact1074 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact620 : T0Space (sp15) :=
  propLogic48 _ _ _ Shared03.fact266 fact619 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact621 : TopologyByExample.TDSpace (sp48) :=
  propLogic48 _ _ _ Shared02.fact754 Shared00.fact1073 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact622 : ¬(T1Space (sp48)) :=
  propLogic44 _ _ _ Shared03.fact1606 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact623 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic44 _ _ _ Shared03.fact1608 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact624 : ¬(T2Space (sp48)) :=
  propLogic44 _ _ _ Shared03.fact1621 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact625 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic46 _ _ _ Shared00.fact1054 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact626 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic44 _ _ _ Shared03.fact1626 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact627 : ¬(Finite (sp48)) :=
  propLogic44 _ _ _ Shared03.fact1597 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact628 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic46 _ _ _ Shared03.fact1155 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact629 : ¬(T1Space (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1606 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact630 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1608 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact631 : ¬(T2Space (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1621 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact632 : TopologyByExample.DSpace (sp45) :=
  propLogic48 _ _ _ Shared03.fact1612 Shared03.fact1142 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact633 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic46 _ _ _ Shared03.fact1160 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact634 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic46 _ _ _ Shared03.fact1154 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact635 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic46 _ _ _ Shared03.fact1127 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact636 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic46 _ _ _ Shared03.fact1152 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact637 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic46 _ _ _ Shared03.fact1131 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact638 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic46 _ _ _ Shared03.fact1135 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact639 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic48 _ _ _ Shared03.fact300 Shared03.fact1140 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact640 : ¬(CompactSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact289 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact641 : LocallyCompactSpace (sp45) :=
  propLogic48 _ _ _ Shared03.fact299 Shared03.fact1150 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact642 : PrespectralSpace (sp45) :=
  propLogic48 _ _ _ Shared03.fact1592 Shared03.fact1139 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact643 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic48 _ _ _ Shared03.fact1588 Shared03.fact1137 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact644 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact337 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact645 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1626 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact646 : ¬(Finite (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1597 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact647 : Countable (sp45) :=
  propLogic48 _ _ _ Shared03.fact310 Shared03.fact1141 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact648 : FirstCountableTopology (sp45) :=
  propLogic48 _ _ _ Shared03.fact1599 Shared03.fact1147 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact649 : SecondCountableTopology (sp45) :=
  propLogic48 _ _ _ Shared03.fact1616 Shared03.fact1153 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact650 : ¬(BaireSpace (sp45)) :=
  propLogic46 _ _ _ Shared03.fact1134 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact651 : T0Space (sp45) :=
  propLogic48 _ _ _ Shared03.fact357 Shared03.fact1156 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact652 : TopologyByExample.TDSpace (sp78) :=
  propLogic36 _ _ _ Shared02.fact754 Shared02.fact813 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact653 : ¬(T1Space (sp78)) :=
  propLogic38 _ _ _ Shared03.fact1606 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact654 : ¬(TopologyByExample.KCSpace (sp78)) :=
  propLogic35 _ _ _ Shared03.fact1148 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact655 : ¬(T2Space (sp78)) :=
  propLogic35 _ _ _ Shared03.fact61 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact656 : TopologyByExample.DSpace (sp78) :=
  propLogic36 _ _ _ Shared03.fact1612 Shared03.fact1128 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact657 : ¬(TopologyByExample.WellFilteredSpace (sp78)) :=
  propLogic35 _ _ _ Shared03.fact9 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact658 : ¬(TopologyByExample.SoberSpace (sp78)) :=
  propLogic35 _ _ _ Shared03.fact10 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact659 : ¬(AlexandrovDiscrete (sp78)) :=
  propLogic35 _ _ _ Shared03.fact1126 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact660 : ¬(TopologyByExample.ScottTopologySpace (sp78)) :=
  propLogic35 _ _ _ Shared03.fact1151 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact661 : ¬(TopologyByExample.BSpace (sp78)) :=
  propLogic35 _ _ _ Shared03.fact1130 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact662 : ¬(TopologyByExample.CSpace (sp78)) :=
  propLogic35 _ _ _ Shared03.fact1129 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact663 : TopologyByExample.CoreCompactSpace (sp78) :=
  propLogic36 _ _ _ Shared03.fact300 Shared03.fact33 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact664 : ¬(CompactSpace (sp78)) :=
  propLogic38 _ _ _ Shared03.fact289 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact665 : LocallyCompactSpace (sp78) :=
  propLogic36 _ _ _ Shared03.fact299 Shared03.fact32 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact666 : PrespectralSpace (sp78) :=
  propLogic36 _ _ _ Shared03.fact1592 Shared03.fact31 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact667 : TopologyByExample.CoherentSpace (sp78) :=
  propLogic36 _ _ _ Shared03.fact1588 Shared02.fact791 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact668 : ¬(TopologicalSpace.NoetherianSpace (sp78)) :=
  propLogic38 _ _ _ Shared03.fact337 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact669 : ¬(ZeroDimensionalSpace (sp78)) :=
  propLogic35 _ _ _ Shared03.fact26 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact670 : ¬(Finite (sp78)) :=
  propLogic35 _ _ _ Shared03.fact1145 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact671 : Countable (sp78) :=
  propLogic36 _ _ _ Shared03.fact310 Shared03.fact21 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact672 : FirstCountableTopology (sp78) :=
  propLogic36 _ _ _ Shared03.fact1599 Shared03.fact48 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact673 : SecondCountableTopology (sp78) :=
  propLogic36 _ _ _ Shared03.fact1616 Shared03.fact22 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact674 : ¬(BaireSpace (sp78)) :=
  propLogic35 _ _ _ Shared03.fact1133 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact675 : T0Space (sp78) :=
  propLogic36 _ _ _ Shared03.fact357 Shared03.fact43 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact676 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic44 _ _ _ Shared03.fact267 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact677 : ¬(T1Space (sp31)) :=
  propLogic44 _ _ _ Shared03.fact1157 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact678 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic44 _ _ _ Shared03.fact1327 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact679 : ¬(T2Space (sp31)) :=
  propLogic44 _ _ _ Shared03.fact1343 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact680 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic46 _ _ _ Shared03.fact1596 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact681 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic46 _ _ _ Shared03.fact1623 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact682 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic46 _ _ _ Shared03.fact1618 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact683 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic44 _ _ _ Shared03.fact268 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact684 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic48 _ _ _ Shared03.fact1333 Shared03.fact1615 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact685 : TopologyByExample.BSpace (sp69) :=
  propLogic79 _ _ _ Shared03.fact1585 Shared03.fact1074 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact686 : TopologyByExample.BSpace (sp31) :=
  propLogic48 _ _ _ Shared03.fact294 fact685 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact687 : TopologyByExample.CSpace (sp31) :=
  propLogic48 _ _ _ Shared03.fact295 Shared03.fact1587 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact688 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic48 _ _ _ Shared03.fact297 Shared03.fact1594 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact689 : ¬(CompactSpace (sp31)) :=
  propLogic46 _ _ _ Shared03.fact1591 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact690 : LocallyCompactSpace (sp31) :=
  propLogic48 _ _ _ Shared03.fact296 Shared03.fact1610 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact691 : PrespectralSpace (sp31) :=
  propLogic48 _ _ _ Shared03.fact993 Shared03.fact1593 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact692 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic48 _ _ _ Shared03.fact917 Shared03.fact1590 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact693 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic46 _ _ _ Shared03.fact1611 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact694 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic44 _ _ _ Shared03.fact1348 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact695 : ¬(Finite (sp31)) :=
  propLogic44 _ _ _ Shared03.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact696 : Countable (sp31) :=
  propLogic48 _ _ _ Shared03.fact309 Shared03.fact1595 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact697 : FirstCountableTopology (sp31) :=
  propLogic48 _ _ _ Shared03.fact1002 Shared03.fact1600 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact698 : SecondCountableTopology (sp31) :=
  propLogic48 _ _ _ Shared03.fact1001 Shared03.fact1617 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact699 : ¬(BaireSpace (sp31)) :=
  propLogic46 _ _ _ Shared03.fact1584 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact700 : T0Space (sp31) :=
  propLogic48 _ _ _ Shared03.fact266 Shared03.fact1619 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact701 : TopologyByExample.TDSpace (sp69) :=
  propLogic79 _ _ _ Shared02.fact754 Shared03.fact209 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact702 : AlexandrovDiscrete (sp69) :=
  propLogic79 _ _ _ Shared03.fact298 Shared03.fact170 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact703 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic2 _ _ fact628 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition704 : Nonempty (sp45) := by
  have h1415 : Nonempty TopologyByExample.KhalimskyLine := condition464
  let : Nonempty TopologyByExample.KhalimskyLine := h1415
  have h1414 : Nonempty (sp45) := inferInstance
  exact h1414
private theorem fact705 : ¬(T1Space (sp18)) :=
  have _h1416 : Nonempty (sp45) := condition704
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact706 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1419 : Nonempty (sp45) := condition704
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact707 : ¬(T2Space (sp18)) :=
  have _h1422 : Nonempty (sp45) := condition704
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact708 : TopologyByExample.DSpace (sp18) :=
  propLogic0 _ _ fact632 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact709 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic2 _ _ fact633 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact710 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic2 _ _ fact634 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact711 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic2 _ _ fact635 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact712 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic2 _ _ fact636 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact713 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic2 _ _ fact637 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact714 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic2 _ _ fact638 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact715 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic0 _ _ fact639 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact716 : CompactSpace (sp18) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact717 : LocallyCompactSpace (sp18) :=
  propLogic0 _ _ fact641 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact718 : PrespectralSpace (sp18) :=
  propLogic0 _ _ fact642 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact719 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic0 _ _ fact643 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact720 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic2 _ _ fact644 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact721 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1451 : Nonempty (sp45) := condition704
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact722 : ¬(Finite (sp18)) :=
  propLogic2 _ _ fact646 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact723 : Countable (sp18) :=
  propLogic0 _ _ fact647 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact724 : FirstCountableTopology (sp18) :=
  propLogic0 _ _ fact648 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact725 : SecondCountableTopology (sp18) :=
  propLogic0 _ _ fact649 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact726 : ¬(BaireSpace (sp18)) :=
  propLogic2 _ _ fact650 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact727 : T0Space (sp18) :=
  propLogic0 _ _ fact651 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact728 : TopologyByExample.TDSpace (sp54) :=
  propLogic0 _ _ fact652 («conditional_rule.open-extension-t-d» (X := (sp78)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition729 : Nonempty (sp78) := by
  have h1469 : Nonempty TopologyByExample.KhalimskyLine := condition464
  let : Nonempty TopologyByExample.KhalimskyLine := h1469
  have h1468 : Nonempty (sp78) := inferInstance
  exact h1468
private theorem fact730 : ¬(T1Space (sp54)) :=
  have _h1470 : Nonempty (sp78) := condition729
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (sp78)))
private theorem fact731 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1473 : Nonempty (sp78) := condition729
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (sp78)))
private theorem fact732 : ¬(T2Space (sp54)) :=
  have _h1476 : Nonempty (sp78) := condition729
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (sp78)))
private theorem fact733 : TopologyByExample.DSpace (sp54) :=
  propLogic0 _ _ fact656 («conditional_rule.open-extension-d-space» (X := (sp78)))
private theorem fact734 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic2 _ _ fact657 («conditional_rule.open-extension-well-filtered» (X := (sp78)))
private theorem fact735 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic2 _ _ fact658 («conditional_rule.open-extension-sober» (X := (sp78)))
private theorem fact736 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic2 _ _ fact659 («conditional_rule.open-extension-alexandrov» (X := (sp78)))
private theorem fact737 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic2 _ _ fact660 («conditional_rule.open-extension-scott» (X := (sp78)))
private theorem fact738 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic2 _ _ fact661 («conditional_rule.open-extension-b-space» (X := (sp78)))
private theorem fact739 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic2 _ _ fact662 («conditional_rule.open-extension-c-space» (X := (sp78)))
private theorem fact740 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic0 _ _ fact663 («conditional_rule.open-extension-core-compact» (X := (sp78)))
private theorem fact741 : CompactSpace (sp54) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp78)))
private theorem fact742 : LocallyCompactSpace (sp54) :=
  propLogic0 _ _ fact665 («conditional_rule.open-extension-locally-compact» (X := (sp78)))
private theorem fact743 : PrespectralSpace (sp54) :=
  propLogic0 _ _ fact666 («conditional_rule.open-extension-compact-open-basis» (X := (sp78)))
private theorem fact744 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic0 _ _ fact667 («conditional_rule.open-extension-coherent» (X := (sp78)))
private theorem fact745 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic2 _ _ fact668 («conditional_rule.open-extension-noetherian» (X := (sp78)))
private theorem fact746 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1505 : Nonempty (sp78) := condition729
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp78)))
private theorem fact747 : ¬(Finite (sp54)) :=
  propLogic2 _ _ fact670 («conditional_rule.open-extension-finite» (X := (sp78)))
private theorem fact748 : Countable (sp54) :=
  propLogic0 _ _ fact671 («conditional_rule.open-extension-countable» (X := (sp78)))
private theorem fact749 : FirstCountableTopology (sp54) :=
  propLogic0 _ _ fact672 («conditional_rule.open-extension-first-countable» (X := (sp78)))
private theorem fact750 : SecondCountableTopology (sp54) :=
  propLogic0 _ _ fact673 («conditional_rule.open-extension-second-countable» (X := (sp78)))
private theorem fact751 : ¬(BaireSpace (sp54)) :=
  propLogic2 _ _ fact674 («conditional_rule.open-extension-baire» (X := (sp78)))
private theorem fact752 : T0Space (sp54) :=
  propLogic0 _ _ fact675 («conditional_rule.open-extension-t0» (X := (sp78)))
private theorem fact753 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic2 _ _ fact676 («conditional_rule.open-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition754 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1523 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1523
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition755 : Nonempty (sp31) := by
  have h1524 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  let : Nonempty TopologyByExample.NatTopScottSpace := h1524
  have h1522 : Nonempty (sp31) := inferInstance
  exact h1522
private theorem fact756 : ¬(T1Space (sp10)) :=
  have _h1525 : Nonempty (sp31) := condition755
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (sp31)))
private theorem fact757 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1528 : Nonempty (sp31) := condition755
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (sp31)))
private theorem fact758 : ¬(T2Space (sp10)) :=
  have _h1531 : Nonempty (sp31) := condition755
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (sp31)))
private theorem fact759 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic2 _ _ fact680 («conditional_rule.open-extension-d-space» (X := (sp31)))
private theorem fact760 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic2 _ _ fact681 («conditional_rule.open-extension-well-filtered» (X := (sp31)))
private theorem fact761 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic2 _ _ fact682 («conditional_rule.open-extension-sober» (X := (sp31)))
private theorem fact762 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic2 _ _ fact683 («conditional_rule.open-extension-alexandrov» (X := (sp31)))
private theorem fact763 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic0 _ _ fact684 («conditional_rule.open-extension-scott» (X := (sp31)))
private theorem fact764 : TopologyByExample.BSpace (sp10) :=
  propLogic0 _ _ fact686 («conditional_rule.open-extension-b-space» (X := (sp31)))
private theorem fact765 : TopologyByExample.CSpace (sp10) :=
  propLogic0 _ _ fact687 («conditional_rule.open-extension-c-space» (X := (sp31)))
private theorem fact766 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic0 _ _ fact688 («conditional_rule.open-extension-core-compact» (X := (sp31)))
private theorem fact767 : CompactSpace (sp10) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp31)))
private theorem fact768 : LocallyCompactSpace (sp10) :=
  propLogic0 _ _ fact690 («conditional_rule.open-extension-locally-compact» (X := (sp31)))
private theorem fact769 : PrespectralSpace (sp10) :=
  propLogic0 _ _ fact691 («conditional_rule.open-extension-compact-open-basis» (X := (sp31)))
private theorem fact770 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic0 _ _ fact692 («conditional_rule.open-extension-coherent» (X := (sp31)))
private theorem fact771 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic2 _ _ fact693 («conditional_rule.open-extension-noetherian» (X := (sp31)))
private theorem fact772 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1560 : Nonempty (sp31) := condition755
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact773 : ¬(Finite (sp10)) :=
  propLogic2 _ _ fact695 («conditional_rule.open-extension-finite» (X := (sp31)))
private theorem fact774 : Countable (sp10) :=
  propLogic0 _ _ fact696 («conditional_rule.open-extension-countable» (X := (sp31)))
private theorem fact775 : FirstCountableTopology (sp10) :=
  propLogic0 _ _ fact697 («conditional_rule.open-extension-first-countable» (X := (sp31)))
private theorem fact776 : SecondCountableTopology (sp10) :=
  propLogic0 _ _ fact698 («conditional_rule.open-extension-second-countable» (X := (sp31)))
private theorem fact777 : ¬(BaireSpace (sp10)) :=
  propLogic2 _ _ fact699 («conditional_rule.open-extension-baire» (X := (sp31)))
private theorem fact778 : T0Space (sp10) :=
  propLogic0 _ _ fact700 («conditional_rule.open-extension-t0» (X := (sp31)))
private theorem fact779 : TopologyByExample.TDSpace (sp36) :=
  propLogic0 _ _ fact701 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition780 : Nonempty (sp69) := by
  have h1578 : Nonempty TopologyByExample.KhalimskyLine := condition464
  let : Nonempty TopologyByExample.KhalimskyLine := h1578
  have h1577 : Nonempty (sp69) := inferInstance
  exact h1577
private theorem fact781 : ¬(T1Space (sp36)) :=
  have _h1579 : Nonempty (sp69) := condition780
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact782 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h1582 : Nonempty (sp69) := condition780
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact783 : ¬(T2Space (sp36)) :=
  have _h1585 : Nonempty (sp69) := condition780
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact784 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic2 _ _ Shared03.fact1596 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact785 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic2 _ _ Shared03.fact1623 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact786 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic2 _ _ Shared03.fact1618 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact787 : AlexandrovDiscrete (sp36) :=
  propLogic0 _ _ fact702 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact788 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic0 _ _ Shared03.fact1615 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact789 : TopologyByExample.BSpace (sp36) :=
  propLogic0 _ _ fact685 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact790 : TopologyByExample.CSpace (sp36) :=
  propLogic0 _ _ Shared03.fact1587 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact791 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic0 _ _ Shared03.fact1594 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact792 : CompactSpace (sp36) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact793 : LocallyCompactSpace (sp36) :=
  propLogic0 _ _ Shared03.fact1610 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact794 : PrespectralSpace (sp36) :=
  propLogic0 _ _ Shared03.fact1593 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact795 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic0 _ _ Shared03.fact1590 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact796 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic2 _ _ Shared03.fact1611 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact797 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h1614 : Nonempty (sp69) := condition780
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact798 : ¬(Finite (sp36)) :=
  propLogic2 _ _ Shared03.fact1598 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact799 : Countable (sp36) :=
  propLogic0 _ _ Shared03.fact1595 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact800 : FirstCountableTopology (sp36) :=
  propLogic0 _ _ Shared03.fact1600 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact801 : SecondCountableTopology (sp36) :=
  propLogic0 _ _ Shared03.fact1617 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact802 : ¬(BaireSpace (sp36)) :=
  propLogic2 _ _ Shared03.fact1584 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact803 : T0Space (sp36) :=
  propLogic0 _ _ Shared03.fact1619 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact804 : TopologyByExample.TDSpace (sp5) :=
  propLogic0 _ _ Shared01.fact1522 («conditional_rule.closed-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition805 : Nonempty (sp80) := by
  have h1632 : Nonempty (sp80) := inferInstance
  exact h1632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition806 : Nonempty (sp25) := by
  have h1633 : Nonempty (sp80) := condition805
  let : Nonempty (sp80) := h1633
  have h1631 : Nonempty (sp25) := inferInstance
  exact h1631
private theorem fact807 : ¬(T1Space (sp5)) :=
  have _h1634 : Nonempty (sp25) := condition806
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact808 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1637 : Nonempty (sp25) := condition806
  propLogic31 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact809 : ¬(T2Space (sp5)) :=
  have _h1640 : Nonempty (sp25) := condition806
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact810 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic2 _ _ Shared01.fact1518 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact811 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic2 _ _ fact30 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact812 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic2 _ _ fact31 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact813 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic6 _ _ fact34 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact814 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic39 _ _ _ fact36 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact815 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic2 _ _ fact47 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact816 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic2 _ _ fact49 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact817 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic0 _ _ Shared01.fact1517 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact818 : ¬(CompactSpace (sp5)) :=
  propLogic2 _ _ fact50 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact819 : LocallyCompactSpace (sp5) :=
  propLogic0 _ _ fact54 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact820 : ¬(PrespectralSpace (sp5)) :=
  propLogic2 _ _ fact55 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact821 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic2 _ _ fact56 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact822 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic2 _ _ fact61 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact823 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1669 : Nonempty (sp25) := condition806
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact824 : ¬(Finite (sp5)) :=
  propLogic2 _ _ fact65 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact825 : ¬(Countable (sp5)) :=
  propLogic2 _ _ fact70 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact826 : ¬(FirstCountableTopology (sp5)) :=
  propLogic2 _ _ fact75 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact827 : ¬(SecondCountableTopology (sp5)) :=
  propLogic2 _ _ fact78 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact828 : BaireSpace (sp5) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact829 : T0Space (sp5) :=
  propLogic0 _ _ Shared01.fact1525 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact830 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp20)) :=
  propLogic0 _ _ fact87 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition831 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1687 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1687
private theorem fact832 : ¬(TopologyByExample.TDSpace (sp62)) :=
  have _h1686 : Nonempty (sp81) := condition24
  have _h1688 : Nonempty TopologyByExample.SpecRealSpace := condition831
  propLogic41 _ _ _ Shared03.fact443 («conditional_rule.product-t-d» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact833 : ¬(T1Space (sp62)) :=
  have _h1691 : Nonempty (sp81) := condition24
  have _h1692 : Nonempty TopologyByExample.SpecRealSpace := condition831
  propLogic41 _ _ _ Shared03.fact1193 («conditional_rule.product-t1» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact834 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1695 : Nonempty (sp81) := condition24
  have _h1696 : Nonempty TopologyByExample.SpecRealSpace := condition831
  propLogic82 _ _ _ Shared03.fact655 («conditional_rule.product-kc-space-factors» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact835 : ¬(T2Space (sp62)) :=
  have _h1699 : Nonempty (sp81) := condition24
  have _h1700 : Nonempty TopologyByExample.SpecRealSpace := condition831
  propLogic34 _ _ _ Shared03.fact659 («conditional_rule.product-t2» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact836 : TopologyByExample.DSpace (sp62) :=
  propLogic18 _ _ _ Shared03.fact417 Shared03.fact415 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact837 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic18 _ _ _ Shared03.fact660 Shared03.fact414 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact838 : TopologyByExample.SoberSpace (sp62) :=
  propLogic18 _ _ _ Shared03.fact658 Shared03.fact413 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact839 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h1709 : Nonempty (sp81) := condition24
  have _h1710 : Nonempty TopologyByExample.SpecRealSpace := condition831
  propLogic34 _ _ _ Shared03.fact648 («conditional_rule.product-alexandrov» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact840 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h1713 : Nonempty (sp81) := condition24
  have _h1714 : Nonempty TopologyByExample.SpecRealSpace := condition831
  propLogic50 _ _ _ _ _ Shared03.fact656 («conditional_rule.product-scott-transfers» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact841 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h1717 : Nonempty (sp81) := condition24
  have _h1718 : Nonempty TopologyByExample.SpecRealSpace := condition831
  propLogic34 _ _ _ Shared03.fact647 («conditional_rule.product-b-space» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact842 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h1721 : Nonempty (sp81) := condition24
  have _h1722 : Nonempty TopologyByExample.SpecRealSpace := condition831
  propLogic34 _ _ _ Shared03.fact652 («conditional_rule.product-c-space» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact843 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic18 _ _ _ Shared03.fact401 Shared03.fact399 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact844 : ¬(CompactSpace (sp62)) :=
  have _h1727 : Nonempty (sp81) := condition24
  have _h1728 : Nonempty TopologyByExample.SpecRealSpace := condition831
  propLogic34 _ _ _ Shared03.fact388 («conditional_rule.product-compact» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact845 : LocallyCompactSpace (sp62) :=
  propLogic18 _ _ _ Shared03.fact400 Shared03.fact398 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact846 : ¬(PrespectralSpace (sp62)) :=
  have _h1733 : Nonempty (sp81) := condition24
  have _h1734 : Nonempty TopologyByExample.SpecRealSpace := condition831
  propLogic34 _ _ _ Shared03.fact392 («conditional_rule.product-compact-open-basis» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact847 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h1737 : Nonempty (sp81) := condition24
  have _h1738 : Nonempty TopologyByExample.SpecRealSpace := condition831
  propLogic81 _ _ _ _ _ Shared03.fact382 («conditional_rule.product-coherent-transfers» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact848 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h1741 : Nonempty (sp81) := condition24
  have _h1742 : Nonempty TopologyByExample.SpecRealSpace := condition831
  propLogic34 _ _ _ Shared03.fact430 («conditional_rule.product-noetherian» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact849 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h1745 : Nonempty (sp81) := condition24
  have _h1746 : Nonempty TopologyByExample.SpecRealSpace := condition831
  propLogic34 _ _ _ Shared03.fact661 («conditional_rule.product-zero-dimensional» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact850 : ¬(Finite (sp62)) :=
  have _h1749 : Nonempty (sp81) := condition24
  have _h1750 : Nonempty TopologyByExample.SpecRealSpace := condition831
  propLogic34 _ _ _ Shared03.fact653 («conditional_rule.product-finite» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact851 : ¬(Countable (sp62)) :=
  have _h1753 : Nonempty (sp81) := condition24
  have _h1754 : Nonempty TopologyByExample.SpecRealSpace := condition831
  propLogic34 _ _ _ Shared03.fact408 («conditional_rule.product-countable» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact852 : ¬(FirstCountableTopology (sp62)) :=
  have _h1757 : Nonempty (sp81) := condition24
  propLogic26 _ _ Shared03.fact1355 («conditional_rule.product-first-countable-second-factor» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact853 : ¬(SecondCountableTopology (sp62)) :=
  have _h1760 : Nonempty (sp81) := condition24
  propLogic26 _ _ Shared02.fact1413 («conditional_rule.product-second-countable-second-factor» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact854 : BaireSpace (sp62) :=
  have _h1763 : Nonempty (sp81) := condition24
  have _h1764 : Nonempty TopologyByExample.SpecRealSpace := condition831
  propLogic84 _ _ _ _ _ _ _ Shared03.fact650 Shared03.fact398 Shared03.fact414 («conditional_rule.product-baire-transfers» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact855 : T0Space (sp62) :=
  propLogic18 _ _ _ Shared03.fact446 Shared03.fact412 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact856 : TopologyByExample.TDSpace (sp55) :=
  propLogic18 _ _ _ Shared03.fact674 Shared03.fact1055 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition857 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1772 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1772
private theorem fact858 : ¬(T1Space (sp55)) :=
  have _h1771 : Nonempty (sp80) := condition805
  have _h1773 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic41 _ _ _ Shared03.fact1385 («conditional_rule.product-t1» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact859 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1776 : Nonempty (sp80) := condition805
  have _h1777 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic120 _ _ _ Shared00.fact690 («conditional_rule.product-kc-space-factors» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact860 : ¬(T2Space (sp55)) :=
  have _h1780 : Nonempty (sp80) := condition805
  have _h1781 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic41 _ _ _ Shared00.fact698 («conditional_rule.product-t2» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact861 : TopologyByExample.DSpace (sp80) :=
  propLogic4 _ _ Shared03.fact673 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp80)))
private theorem fact862 : TopologyByExample.DSpace (sp55) :=
  propLogic18 _ _ _ fact861 Shared03.fact1018 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact863 : TopologyByExample.WellFilteredSpace (sp80) :=
  propLogic76 _ _ _ _ _ _ _ _ _ _ Shared03.fact663 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact864 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic18 _ _ _ fact863 Shared03.fact1020 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact865 : TopologyByExample.SoberSpace (sp55) :=
  propLogic18 _ _ _ fact51 Shared03.fact1019 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact866 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h1794 : Nonempty (sp80) := condition805
  have _h1795 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ fact33 («conditional_rule.product-alexandrov» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact867 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h1798 : Nonempty (sp80) := condition805
  have _h1799 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic50 _ _ _ _ _ fact35 («conditional_rule.product-scott-transfers» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact868 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h1802 : Nonempty (sp80) := condition805
  have _h1803 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ fact46 («conditional_rule.product-b-space» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact869 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h1806 : Nonempty (sp80) := condition805
  have _h1807 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ fact48 («conditional_rule.product-c-space» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact870 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic18 _ _ _ Shared03.fact671 Shared03.fact303 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact871 : CompactSpace (sp80) :=
  propLogic8 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact872 : CompactSpace (sp55) :=
  propLogic18 _ _ _ fact871 Shared03.fact1027 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact873 : LocallyCompactSpace (sp55) :=
  propLogic18 _ _ _ fact52 Shared03.fact302 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact874 : ¬(PrespectralSpace (sp55)) :=
  have _h1818 : Nonempty (sp80) := condition805
  have _h1819 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ fact45 («conditional_rule.product-compact-open-basis» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact875 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h1822 : Nonempty (sp80) := condition805
  have _h1823 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic45 _ _ _ _ _ Shared03.fact280 («conditional_rule.product-coherent-transfers» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact876 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h1826 : Nonempty (sp80) := condition805
  have _h1827 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ fact60 («conditional_rule.product-noetherian» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact877 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1830 : Nonempty (sp80) := condition805
  have _h1831 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ fact44 («conditional_rule.product-zero-dimensional» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact878 : ¬(Finite (sp55)) :=
  have _h1834 : Nonempty (sp80) := condition805
  have _h1835 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ fact64 («conditional_rule.product-finite» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact879 : ¬(Countable (sp55)) :=
  have _h1838 : Nonempty (sp80) := condition805
  have _h1839 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ fact69 («conditional_rule.product-countable» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact880 : ¬(FirstCountableTopology (sp55)) :=
  have _h1842 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic26 _ _ fact74 («conditional_rule.product-first-countable-first-factor» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact881 : ¬(SecondCountableTopology (sp55)) :=
  have _h1845 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic26 _ _ fact77 («conditional_rule.product-second-countable-first-factor» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact882 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic18 _ _ _ Shared03.fact667 Shared03.fact668 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact883 : BaireSpace (sp80) :=
  propLogic28 _ _ fact882 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact884 : BaireSpace (sp55) :=
  have _h1852 : Nonempty (sp80) := condition805
  have _h1853 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic84 _ _ _ _ _ _ _ fact883 Shared03.fact302 Shared03.fact1020 («conditional_rule.product-baire-transfers» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact885 : T0Space (sp55) :=
  propLogic18 _ _ _ Shared03.fact676 Shared03.fact358 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact886 : TopologyByExample.TDSpace (sp67) :=
  propLogic0 _ _ Shared03.fact674 («conditional_rule.open-extension-t-d» (X := (sp80)))
private theorem fact887 : ¬(T1Space (sp67)) :=
  have _h1860 : Nonempty (sp80) := condition805
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (sp80)))
private theorem fact888 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h1863 : Nonempty (sp80) := condition805
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (sp80)))
private theorem fact889 : ¬(T2Space (sp67)) :=
  have _h1866 : Nonempty (sp80) := condition805
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (sp80)))
private theorem fact890 : TopologyByExample.DSpace (sp67) :=
  propLogic0 _ _ fact861 («conditional_rule.open-extension-d-space» (X := (sp80)))
private theorem fact891 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic0 _ _ fact863 («conditional_rule.open-extension-well-filtered» (X := (sp80)))
private theorem fact892 : TopologyByExample.SoberSpace (sp67) :=
  propLogic0 _ _ fact51 («conditional_rule.open-extension-sober» (X := (sp80)))
private theorem fact893 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic2 _ _ fact33 («conditional_rule.open-extension-alexandrov» (X := (sp80)))
private theorem fact894 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic2 _ _ fact35 («conditional_rule.open-extension-scott» (X := (sp80)))
private theorem fact895 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic2 _ _ fact46 («conditional_rule.open-extension-b-space» (X := (sp80)))
private theorem fact896 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic2 _ _ fact48 («conditional_rule.open-extension-c-space» (X := (sp80)))
private theorem fact897 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic0 _ _ Shared03.fact671 («conditional_rule.open-extension-core-compact» (X := (sp80)))
private theorem fact898 : CompactSpace (sp67) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp80)))
private theorem fact899 : LocallyCompactSpace (sp67) :=
  propLogic0 _ _ fact52 («conditional_rule.open-extension-locally-compact» (X := (sp80)))
private theorem fact900 : ¬(PrespectralSpace (sp67)) :=
  propLogic2 _ _ fact45 («conditional_rule.open-extension-compact-open-basis» (X := (sp80)))
private theorem fact901 : TopologyByExample.CoherentSpace (sp80) :=
  propLogic69 _ _ _ _ _ _ _ _ _ _ Shared03.fact663 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact902 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic0 _ _ fact901 («conditional_rule.open-extension-coherent» (X := (sp80)))
private theorem fact903 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic2 _ _ fact60 («conditional_rule.open-extension-noetherian» (X := (sp80)))
private theorem fact904 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h1897 : Nonempty (sp80) := condition805
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp80)))
private theorem fact905 : ¬(Finite (sp67)) :=
  propLogic2 _ _ fact64 («conditional_rule.open-extension-finite» (X := (sp80)))
private theorem fact906 : ¬(Countable (sp67)) :=
  propLogic2 _ _ fact69 («conditional_rule.open-extension-countable» (X := (sp80)))
private theorem fact907 : ¬(FirstCountableTopology (sp67)) :=
  propLogic2 _ _ fact74 («conditional_rule.open-extension-first-countable» (X := (sp80)))
private theorem fact908 : ¬(SecondCountableTopology (sp67)) :=
  propLogic2 _ _ fact77 («conditional_rule.open-extension-second-countable» (X := (sp80)))
private theorem fact909 : BaireSpace (sp67) :=
  propLogic0 _ _ fact883 («conditional_rule.open-extension-baire» (X := (sp80)))
private theorem fact910 : T0Space (sp67) :=
  propLogic0 _ _ Shared03.fact676 («conditional_rule.open-extension-t0» (X := (sp80)))
private theorem fact911 : T2Space (sp80) :=
  propLogic155 _ _ _ Shared03.fact663 Shared03.fact668 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact912 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic2 _ _ fact136 («conditional_rule.closed-extension-t-d» (X := (sp30)))
private theorem fact913 : ¬(T1Space (sp8)) :=
  have _h1916 : Nonempty (sp30) := condition226
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact914 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h1919 : Nonempty (sp30) := condition226
  propLogic31 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact915 : ¬(T2Space (sp8)) :=
  have _h1922 : Nonempty (sp30) := condition226
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact916 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic2 _ _ fact140 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact917 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic2 _ _ fact141 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact918 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic2 _ _ fact142 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact919 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic6 _ _ fact143 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact920 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic39 _ _ _ fact144 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact921 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic2 _ _ fact145 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact922 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic2 _ _ fact146 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact923 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic0 _ _ fact147 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact924 : ¬(CompactSpace (sp8)) :=
  propLogic2 _ _ fact148 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact925 : LocallyCompactSpace (sp8) :=
  propLogic0 _ _ fact149 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact926 : ¬(PrespectralSpace (sp8)) :=
  propLogic2 _ _ fact150 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact927 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic2 _ _ fact151 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact928 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic2 _ _ fact152 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact929 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1951 : Nonempty (sp30) := condition226
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact930 : ¬(Finite (sp8)) :=
  propLogic2 _ _ fact154 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact931 : ¬(Countable (sp8)) :=
  propLogic2 _ _ fact155 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact932 : FirstCountableTopology (sp8) :=
  propLogic0 _ _ fact156 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact933 : ¬(SecondCountableTopology (sp8)) :=
  propLogic2 _ _ fact157 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact934 : BaireSpace (sp8) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact935 : T0Space (sp8) :=
  propLogic0 _ _ fact159 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact936 : TopologyByExample.TDSpace (sp17) :=
  propLogic0 _ _ fact200 («conditional_rule.closed-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition937 : Nonempty (sp47) := by
  have h1969 : Nonempty TopologyByExample.LongRay := condition225
  let : Nonempty TopologyByExample.LongRay := h1969
  have h1968 : Nonempty (sp47) := inferInstance
  exact h1968
private theorem fact938 : ¬(T1Space (sp17)) :=
  have _h1970 : Nonempty (sp47) := condition937
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact939 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h1973 : Nonempty (sp47) := condition937
  propLogic31 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact940 : ¬(T2Space (sp17)) :=
  have _h1976 : Nonempty (sp47) := condition937
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact941 : TopologyByExample.DSpace (sp17) :=
  propLogic0 _ _ fact204 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact942 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic2 _ _ fact205 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact943 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic2 _ _ fact206 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact944 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic6 _ _ fact207 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact945 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic39 _ _ _ fact208 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact946 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic2 _ _ fact209 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact947 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic2 _ _ fact210 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact948 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic0 _ _ fact211 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact949 : ¬(CompactSpace (sp17)) :=
  propLogic2 _ _ fact212 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact950 : LocallyCompactSpace (sp17) :=
  propLogic0 _ _ fact213 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact951 : ¬(PrespectralSpace (sp17)) :=
  propLogic2 _ _ fact214 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact952 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic2 _ _ fact215 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact953 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic2 _ _ fact216 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact954 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2005 : Nonempty (sp47) := condition937
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact955 : ¬(Finite (sp17)) :=
  propLogic2 _ _ fact218 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact956 : ¬(Countable (sp17)) :=
  propLogic2 _ _ fact219 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact957 : FirstCountableTopology (sp17) :=
  propLogic0 _ _ fact220 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact958 : ¬(SecondCountableTopology (sp17)) :=
  propLogic2 _ _ fact221 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact959 : BaireSpace (sp17) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact960 : T0Space (sp17) :=
  propLogic0 _ _ fact223 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact961 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic35 _ _ _ Shared00.fact1270 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact962 : ¬(T1Space (sp41)) :=
  propLogic35 _ _ _ Shared00.fact1273 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact963 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic35 _ _ _ Shared00.fact1262 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact964 : ¬(T2Space (sp41)) :=
  propLogic35 _ _ _ Shared00.fact1275 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact965 : TopologyByExample.DSpace (sp41) :=
  propLogic36 _ _ _ Shared03.fact707 Shared00.fact1257 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact966 : TopologyByExample.WellFilteredSpace TopologyByExample.LongRay :=
  propLogic13 _ _ Shared03.fact684 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact967 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic36 _ _ _ fact966 Shared00.fact1277 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact968 : TopologyByExample.SoberSpace TopologyByExample.LongRay :=
  propLogic4 _ _ Shared03.fact678 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.LongRay)))
private theorem fact969 : TopologyByExample.SoberSpace (sp41) :=
  propLogic36 _ _ _ fact968 Shared00.fact1269 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact970 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic38 _ _ _ Shared03.fact683 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact971 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic38 _ _ _ Shared03.fact711 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact972 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic38 _ _ _ Shared03.fact690 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact973 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic38 _ _ _ Shared03.fact698 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact974 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic36 _ _ _ Shared03.fact703 Shared00.fact1255 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact975 : ¬(CompactSpace (sp41)) :=
  propLogic38 _ _ _ Shared03.fact700 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact976 : LocallyCompactSpace (sp41) :=
  propLogic36 _ _ _ Shared03.fact702 Shared00.fact1263 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact977 : ¬(PrespectralSpace (sp41)) :=
  propLogic38 _ _ _ Shared03.fact689 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact978 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic35 _ _ _ Shared00.fact1252 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact979 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic38 _ _ _ Shared03.fact710 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact980 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic38 _ _ _ Shared03.fact688 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact981 : ¬(Finite (sp41)) :=
  propLogic38 _ _ _ Shared03.fact708 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact982 : ¬(Countable (sp41)) :=
  propLogic38 _ _ _ Shared03.fact706 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact983 : FirstCountableTopology (sp41) :=
  propLogic36 _ _ _ Shared03.fact709 Shared00.fact1260 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact984 : ¬(SecondCountableTopology (sp41)) :=
  propLogic38 _ _ _ Shared03.fact712 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact985 : BaireSpace (sp41) :=
  propLogic36 _ _ _ Shared03.fact696 Shared00.fact1247 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact986 : T0Space (sp41) :=
  propLogic36 _ _ _ Shared03.fact713 Shared00.fact1271 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact987 : TopologyByExample.TDSpace (sp63) :=
  propLogic18 _ _ _ Shared03.fact697 Shared03.fact1055 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact988 : ¬(T1Space (sp63)) :=
  have _h2074 : Nonempty TopologyByExample.LongRay := condition225
  have _h2075 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic41 _ _ _ Shared03.fact1385 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact989 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2078 : Nonempty TopologyByExample.LongRay := condition225
  have _h2079 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic120 _ _ _ Shared00.fact690 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact990 : ¬(T2Space (sp63)) :=
  have _h2082 : Nonempty TopologyByExample.LongRay := condition225
  have _h2083 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic41 _ _ _ Shared00.fact698 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact991 : TopologyByExample.DSpace (sp63) :=
  propLogic18 _ _ _ Shared03.fact707 Shared03.fact1018 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact992 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic18 _ _ _ fact966 Shared03.fact1020 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact993 : TopologyByExample.SoberSpace (sp63) :=
  propLogic18 _ _ _ fact968 Shared03.fact1019 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact994 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h2092 : Nonempty TopologyByExample.LongRay := condition225
  have _h2093 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ Shared03.fact683 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact995 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h2096 : Nonempty TopologyByExample.LongRay := condition225
  have _h2097 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic50 _ _ _ _ _ Shared03.fact711 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact996 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h2100 : Nonempty TopologyByExample.LongRay := condition225
  have _h2101 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ Shared03.fact690 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact997 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h2104 : Nonempty TopologyByExample.LongRay := condition225
  have _h2105 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ Shared03.fact698 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact998 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic18 _ _ _ Shared03.fact703 Shared03.fact303 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact999 : ¬(CompactSpace (sp63)) :=
  have _h2110 : Nonempty TopologyByExample.LongRay := condition225
  have _h2111 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ Shared03.fact700 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1000 : LocallyCompactSpace (sp63) :=
  propLogic18 _ _ _ Shared03.fact702 Shared03.fact302 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1001 : ¬(PrespectralSpace (sp63)) :=
  have _h2116 : Nonempty TopologyByExample.LongRay := condition225
  have _h2117 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ Shared03.fact689 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1002 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h2120 : Nonempty TopologyByExample.LongRay := condition225
  have _h2121 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic45 _ _ _ _ _ Shared03.fact280 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1003 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h2124 : Nonempty TopologyByExample.LongRay := condition225
  have _h2125 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ Shared03.fact710 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1004 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2128 : Nonempty TopologyByExample.LongRay := condition225
  have _h2129 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ Shared03.fact688 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1005 : ¬(Finite (sp63)) :=
  have _h2132 : Nonempty TopologyByExample.LongRay := condition225
  have _h2133 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ Shared03.fact708 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1006 : ¬(Countable (sp63)) :=
  have _h2136 : Nonempty TopologyByExample.LongRay := condition225
  have _h2137 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic34 _ _ _ Shared03.fact706 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1007 : FirstCountableTopology (sp63) :=
  propLogic18 _ _ _ Shared03.fact709 Shared03.fact1042 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1008 : ¬(SecondCountableTopology (sp63)) :=
  have _h2142 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic26 _ _ Shared03.fact712 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1009 : BaireSpace (sp63) :=
  have _h2145 : Nonempty TopologyByExample.LongRay := condition225
  have _h2146 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition857
  propLogic84 _ _ _ _ _ _ _ Shared03.fact696 Shared03.fact302 Shared03.fact1020 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1010 : T0Space (sp63) :=
  propLogic18 _ _ _ Shared03.fact713 Shared03.fact358 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1011 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic27 _ _ fact224 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact1012 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic27 _ _ fact230 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1013 : ¬(T1Space (sp1)) :=
  propLogic1 _ _ fact1012 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1014 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic27 _ _ fact241 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1015 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic1 _ _ fact1014 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1016 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic8 _ («conditional_rule.closed-extension-path-connected» (X := (sp9)))
private theorem fact1017 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have _h2165 : Nonempty (sp30) := condition226
  propLogic31 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp30)))
private theorem fact1018 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic26 _ _ fact1017 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp9)))
private theorem fact1019 : ¬(T2Space (sp1)) :=
  propLogic24 _ _ _ fact1016 fact1018 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1020 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic27 _ _ fact231 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1021 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic27 _ _ fact232 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1022 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic26 _ _ fact233 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1023 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic136 _ _ _ fact234 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1024 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic27 _ _ fact235 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1025 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic27 _ _ fact236 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1026 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic29 _ _ fact237 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1027 : CompactSpace (sp1) :=
  propLogic29 _ _ fact238 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1028 : LocallyCompactSpace (sp1) :=
  propLogic29 _ _ fact239 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1029 : ¬(PrespectralSpace (sp1)) :=
  propLogic27 _ _ fact240 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1030 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic27 _ _ fact242 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1031 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic24 _ _ _ fact1028 fact1029 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp1)))
private theorem fact1032 : ¬(Finite (sp1)) :=
  propLogic27 _ _ fact244 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1033 : ¬(Countable (sp1)) :=
  propLogic27 _ _ fact245 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1034 : FirstCountableTopology (sp1) :=
  propLogic29 _ _ fact246 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1035 : ¬(SecondCountableTopology (sp1)) :=
  propLogic27 _ _ fact247 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1036 : BaireSpace (sp1) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1037 : T0Space (sp1) :=
  propLogic29 _ _ fact249 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1038 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic2 _ _ fact250 («conditional_rule.closed-extension-t-d» (X := (sp73)))
private theorem fact1039 : ¬(T1Space (sp42)) :=
  have _h2208 : Nonempty (sp73) := condition347
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (sp73)))
private theorem fact1040 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h2211 : Nonempty (sp73) := condition347
  propLogic31 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp73)))
private theorem fact1041 : ¬(T2Space (sp42)) :=
  have _h2214 : Nonempty (sp73) := condition347
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (sp73)))
private theorem fact1042 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic2 _ _ fact254 («conditional_rule.closed-extension-d-space» (X := (sp73)))
private theorem fact1043 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic2 _ _ fact255 («conditional_rule.closed-extension-well-filtered» (X := (sp73)))
private theorem fact1044 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic2 _ _ fact256 («conditional_rule.closed-extension-sober» (X := (sp73)))
private theorem fact1045 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic6 _ _ fact257 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp73)))
private theorem fact1046 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic39 _ _ _ fact258 («conditional_rule.closed-extension-scott» (X := (sp73)))
private theorem fact1047 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic2 _ _ fact259 («conditional_rule.closed-extension-b-space» (X := (sp73)))
private theorem fact1048 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic2 _ _ fact260 («conditional_rule.closed-extension-c-space» (X := (sp73)))
private theorem fact1049 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic0 _ _ fact261 («conditional_rule.closed-extension-core-compact» (X := (sp73)))
private theorem fact1050 : ¬(CompactSpace (sp42)) :=
  propLogic2 _ _ fact262 («conditional_rule.closed-extension-compact» (X := (sp73)))
private theorem fact1051 : LocallyCompactSpace (sp42) :=
  propLogic0 _ _ fact263 («conditional_rule.closed-extension-locally-compact» (X := (sp73)))
private theorem fact1052 : ¬(PrespectralSpace (sp42)) :=
  propLogic2 _ _ fact264 («conditional_rule.closed-extension-compact-open-basis» (X := (sp73)))
private theorem fact1053 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic0 _ _ fact265 («conditional_rule.closed-extension-coherent» (X := (sp73)))
private theorem fact1054 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic2 _ _ fact266 («conditional_rule.closed-extension-noetherian» (X := (sp73)))
private theorem fact1055 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h2243 : Nonempty (sp73) := condition347
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact1056 : ¬(Finite (sp42)) :=
  propLogic2 _ _ fact268 («conditional_rule.closed-extension-finite» (X := (sp73)))
private theorem fact1057 : ¬(Countable (sp42)) :=
  propLogic2 _ _ fact269 («conditional_rule.closed-extension-countable» (X := (sp73)))
private theorem fact1058 : FirstCountableTopology (sp42) :=
  propLogic0 _ _ fact270 («conditional_rule.closed-extension-first-countable» (X := (sp73)))
private theorem fact1059 : ¬(SecondCountableTopology (sp42)) :=
  propLogic2 _ _ fact271 («conditional_rule.closed-extension-second-countable» (X := (sp73)))
private theorem fact1060 : BaireSpace (sp42) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp73)))
private theorem fact1061 : T0Space (sp42) :=
  propLogic0 _ _ fact273 («conditional_rule.closed-extension-t0» (X := (sp73)))
private theorem fact1062 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic2 _ _ fact274 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1063 : Nonempty (sp52) := by
  have h2261 : Nonempty TopologyByExample.LongRay := condition225
  let : Nonempty TopologyByExample.LongRay := h2261
  have h2260 : Nonempty (sp52) := inferInstance
  exact h2260
private theorem fact1064 : ¬(T1Space (sp22)) :=
  have _h2262 : Nonempty (sp52) := condition1063
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1065 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2265 : Nonempty (sp52) := condition1063
  propLogic31 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1066 : ¬(T2Space (sp22)) :=
  have _h2268 : Nonempty (sp52) := condition1063
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1067 : TopologyByExample.DSpace (sp22) :=
  propLogic0 _ _ fact278 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1068 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic2 _ _ fact279 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1069 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic2 _ _ fact280 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1070 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic6 _ _ fact281 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1071 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic39 _ _ _ fact282 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1072 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic2 _ _ fact283 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1073 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic2 _ _ fact284 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1074 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic0 _ _ fact285 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1075 : ¬(CompactSpace (sp22)) :=
  propLogic2 _ _ fact286 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1076 : LocallyCompactSpace (sp22) :=
  propLogic0 _ _ fact287 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1077 : ¬(PrespectralSpace (sp22)) :=
  propLogic2 _ _ fact288 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1078 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic0 _ _ fact289 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1079 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic2 _ _ fact290 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1080 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2297 : Nonempty (sp52) := condition1063
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1081 : ¬(Finite (sp22)) :=
  propLogic2 _ _ fact292 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1082 : ¬(Countable (sp22)) :=
  propLogic2 _ _ fact293 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1083 : FirstCountableTopology (sp22) :=
  propLogic0 _ _ fact294 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1084 : ¬(SecondCountableTopology (sp22)) :=
  propLogic2 _ _ fact295 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1085 : BaireSpace (sp22) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1086 : T0Space (sp22) :=
  propLogic0 _ _ fact297 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1087 : TopologyByExample.TDSpace (sp56) :=
  propLogic0 _ _ fact322 («conditional_rule.closed-extension-t-d» (X := (sp79)))
private theorem fact1088 : ¬(T1Space (sp56)) :=
  have _h2314 : Nonempty (sp79) := condition372
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (sp79)))
private theorem fact1089 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2317 : Nonempty (sp79) := condition372
  propLogic31 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp79)))
private theorem fact1090 : ¬(T2Space (sp56)) :=
  have _h2320 : Nonempty (sp79) := condition372
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (sp79)))
private theorem fact1091 : TopologyByExample.DSpace (sp56) :=
  propLogic0 _ _ fact326 («conditional_rule.closed-extension-d-space» (X := (sp79)))
private theorem fact1092 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic2 _ _ fact327 («conditional_rule.closed-extension-well-filtered» (X := (sp79)))
private theorem fact1093 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic2 _ _ fact328 («conditional_rule.closed-extension-sober» (X := (sp79)))
private theorem fact1094 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic6 _ _ fact329 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp79)))
private theorem fact1095 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic39 _ _ _ fact330 («conditional_rule.closed-extension-scott» (X := (sp79)))
private theorem fact1096 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic2 _ _ fact331 («conditional_rule.closed-extension-b-space» (X := (sp79)))
private theorem fact1097 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic2 _ _ fact332 («conditional_rule.closed-extension-c-space» (X := (sp79)))
private theorem fact1098 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic0 _ _ fact333 («conditional_rule.closed-extension-core-compact» (X := (sp79)))
private theorem fact1099 : ¬(CompactSpace (sp56)) :=
  propLogic2 _ _ fact334 («conditional_rule.closed-extension-compact» (X := (sp79)))
private theorem fact1100 : LocallyCompactSpace (sp56) :=
  propLogic0 _ _ fact335 («conditional_rule.closed-extension-locally-compact» (X := (sp79)))
private theorem fact1101 : ¬(PrespectralSpace (sp56)) :=
  propLogic2 _ _ fact336 («conditional_rule.closed-extension-compact-open-basis» (X := (sp79)))
private theorem fact1102 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic0 _ _ fact337 («conditional_rule.closed-extension-coherent» (X := (sp79)))
private theorem fact1103 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic2 _ _ fact338 («conditional_rule.closed-extension-noetherian» (X := (sp79)))
private theorem fact1104 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2349 : Nonempty (sp79) := condition372
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp79)))
private theorem fact1105 : ¬(Finite (sp56)) :=
  propLogic2 _ _ fact340 («conditional_rule.closed-extension-finite» (X := (sp79)))
private theorem fact1106 : ¬(Countable (sp56)) :=
  propLogic2 _ _ fact341 («conditional_rule.closed-extension-countable» (X := (sp79)))
private theorem fact1107 : FirstCountableTopology (sp56) :=
  propLogic0 _ _ fact342 («conditional_rule.closed-extension-first-countable» (X := (sp79)))
private theorem fact1108 : ¬(SecondCountableTopology (sp56)) :=
  propLogic2 _ _ fact343 («conditional_rule.closed-extension-second-countable» (X := (sp79)))
private theorem fact1109 : BaireSpace (sp56) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp79)))
private theorem fact1110 : T0Space (sp56) :=
  propLogic0 _ _ fact345 («conditional_rule.closed-extension-t0» (X := (sp79)))
private theorem fact1111 : ¬(TopologyByExample.TDSpace (sp70)) :=
  propLogic41 _ _ _ Shared03.fact267 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1112 : ¬(T1Space (sp70)) :=
  propLogic41 _ _ _ Shared03.fact1157 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1113 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic41 _ _ _ Shared03.fact1327 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1114 : ¬(T2Space (sp70)) :=
  propLogic41 _ _ _ Shared03.fact1343 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1115 : TopologyByExample.DSpace (sp70) :=
  propLogic79 _ _ _ Shared03.fact707 Shared03.fact927 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1116 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic79 _ _ _ fact966 Shared03.fact949 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1117 : TopologyByExample.SoberSpace (sp70) :=
  propLogic79 _ _ _ fact968 Shared03.fact948 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1118 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic34 _ _ _ Shared03.fact683 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1119 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic34 _ _ _ Shared03.fact711 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1120 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic34 _ _ _ Shared03.fact690 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1121 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic34 _ _ _ Shared03.fact698 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1122 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic79 _ _ _ Shared03.fact703 Shared03.fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1123 : ¬(CompactSpace (sp70)) :=
  propLogic34 _ _ _ Shared03.fact700 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1124 : LocallyCompactSpace (sp70) :=
  propLogic79 _ _ _ Shared03.fact702 Shared03.fact296 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1125 : ¬(PrespectralSpace (sp70)) :=
  propLogic34 _ _ _ Shared03.fact689 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1126 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic79 _ _ _ Shared03.fact699 Shared03.fact917 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1127 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic34 _ _ _ Shared03.fact710 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1128 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic34 _ _ _ Shared03.fact688 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1129 : ¬(Finite (sp70)) :=
  propLogic34 _ _ _ Shared03.fact708 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1130 : ¬(Countable (sp70)) :=
  propLogic34 _ _ _ Shared03.fact706 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1131 : FirstCountableTopology (sp70) :=
  propLogic79 _ _ _ Shared03.fact709 Shared03.fact1002 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1132 : ¬(SecondCountableTopology (sp70)) :=
  propLogic34 _ _ _ Shared03.fact712 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1133 : BaireSpace (sp70) :=
  propLogic79 _ _ _ Shared03.fact696 Shared02.fact761 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1134 : T0Space (sp70) :=
  propLogic79 _ _ _ Shared03.fact713 Shared03.fact266 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1135 : TopologyByExample.TDSpace (sp75) :=
  propLogic29 _ _ Shared03.fact697 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1136 : ¬(T1Space (sp75)) :=
  have _h2414 : Nonempty TopologyByExample.LongRay := condition225
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1137 : ¬(TopologyByExample.KCSpace (sp75)) :=
  have _h2417 : Nonempty TopologyByExample.LongRay := condition225
  propLogic31 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1138 : ¬(T2Space (sp75)) :=
  have _h2420 : Nonempty TopologyByExample.LongRay := condition225
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1139 : TopologyByExample.DSpace (sp75) :=
  propLogic29 _ _ Shared03.fact707 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1140 : TopologyByExample.WellFilteredSpace (sp75) :=
  propLogic29 _ _ fact966 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1141 : TopologyByExample.SoberSpace (sp75) :=
  propLogic29 _ _ fact968 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1142 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic26 _ _ Shared03.fact683 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1143 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic136 _ _ _ Shared03.fact711 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1144 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic27 _ _ Shared03.fact690 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1145 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic27 _ _ Shared03.fact698 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1146 : TopologyByExample.CoreCompactSpace (sp75) :=
  propLogic29 _ _ Shared03.fact703 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1147 : ¬(CompactSpace (sp75)) :=
  propLogic27 _ _ Shared03.fact700 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1148 : LocallyCompactSpace (sp75) :=
  propLogic29 _ _ Shared03.fact702 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1149 : ¬(PrespectralSpace (sp75)) :=
  propLogic27 _ _ Shared03.fact689 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1150 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic29 _ _ Shared03.fact699 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1151 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic27 _ _ Shared03.fact710 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1152 : ¬(ZeroDimensionalSpace (sp75)) :=
  have _h2449 : Nonempty TopologyByExample.LongRay := condition225
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1153 : ¬(Finite (sp75)) :=
  propLogic27 _ _ Shared03.fact708 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1154 : ¬(Countable (sp75)) :=
  propLogic27 _ _ Shared03.fact706 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1155 : FirstCountableTopology (sp75) :=
  propLogic29 _ _ Shared03.fact709 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1156 : ¬(SecondCountableTopology (sp75)) :=
  propLogic27 _ _ Shared03.fact712 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1157 : BaireSpace (sp75) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1158 : T0Space (sp75) :=
  propLogic29 _ _ Shared03.fact713 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1159 : TopologyByExample.TDSpace (sp77) :=
  propLogic0 _ _ Shared03.fact697 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1160 : ¬(T1Space (sp77)) :=
  have _h2466 : Nonempty TopologyByExample.LongRay := condition225
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1161 : ¬(TopologyByExample.KCSpace (sp77)) :=
  have _h2469 : Nonempty TopologyByExample.LongRay := condition225
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1162 : ¬(T2Space (sp77)) :=
  have _h2472 : Nonempty TopologyByExample.LongRay := condition225
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1163 : TopologyByExample.DSpace (sp77) :=
  propLogic0 _ _ Shared03.fact707 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1164 : TopologyByExample.WellFilteredSpace (sp77) :=
  propLogic0 _ _ fact966 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1165 : TopologyByExample.SoberSpace (sp77) :=
  propLogic0 _ _ fact968 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1166 : ¬(AlexandrovDiscrete (sp77)) :=
  propLogic2 _ _ Shared03.fact683 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1167 : ¬(TopologyByExample.ScottTopologySpace (sp77)) :=
  propLogic2 _ _ Shared03.fact711 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1168 : ¬(TopologyByExample.BSpace (sp77)) :=
  propLogic2 _ _ Shared03.fact690 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1169 : ¬(TopologyByExample.CSpace (sp77)) :=
  propLogic2 _ _ Shared03.fact698 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1170 : TopologyByExample.CoreCompactSpace (sp77) :=
  propLogic0 _ _ Shared03.fact703 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1171 : CompactSpace (sp77) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1172 : LocallyCompactSpace (sp77) :=
  propLogic0 _ _ Shared03.fact702 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1173 : ¬(PrespectralSpace (sp77)) :=
  propLogic2 _ _ Shared03.fact689 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1174 : TopologyByExample.CoherentSpace (sp77) :=
  propLogic0 _ _ Shared03.fact699 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1175 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  propLogic2 _ _ Shared03.fact710 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1176 : ¬(ZeroDimensionalSpace (sp77)) :=
  have _h2501 : Nonempty TopologyByExample.LongRay := condition225
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1177 : ¬(Finite (sp77)) :=
  propLogic2 _ _ Shared03.fact708 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1178 : ¬(Countable (sp77)) :=
  propLogic2 _ _ Shared03.fact706 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1179 : FirstCountableTopology (sp77) :=
  propLogic0 _ _ Shared03.fact709 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1180 : ¬(SecondCountableTopology (sp77)) :=
  propLogic2 _ _ Shared03.fact712 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1181 : BaireSpace (sp77) :=
  propLogic0 _ _ Shared03.fact696 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1182 : T0Space (sp77) :=
  propLogic0 _ _ Shared03.fact713 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1183 : TopologyByExample.TDSpace (sp27) :=
  propLogic36 _ _ _ Shared01.fact680 Shared00.fact1173 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1184 : ¬(T1Space (sp27)) :=
  propLogic35 _ _ _ Shared00.fact1176 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1185 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic35 _ _ _ Shared00.fact1164 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1186 : ¬(T2Space (sp27)) :=
  propLogic35 _ _ _ Shared00.fact1177 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1187 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic35 _ _ _ Shared00.fact1160 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1188 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic35 _ _ _ Shared00.fact1178 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1189 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic35 _ _ _ Shared00.fact1171 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1190 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic38 _ _ _ Shared01.fact653 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1191 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic38 _ _ _ Shared01.fact681 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1192 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic38 _ _ _ Shared01.fact659 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1193 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic38 _ _ _ Shared01.fact658 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1194 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic38 _ _ _ Shared01.fact670 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1195 : ¬(CompactSpace (sp27)) :=
  propLogic38 _ _ _ Shared01.fact665 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1196 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic38 _ _ _ Shared01.fact657 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1197 : ¬(PrespectralSpace (sp27)) :=
  propLogic38 _ _ _ Shared01.fact666 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1198 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic35 _ _ _ Shared00.fact1158 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1199 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic38 _ _ _ Shared01.fact679 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1200 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic38 _ _ _ Shared01.fact684 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1201 : ¬(Finite (sp27)) :=
  propLogic38 _ _ _ Shared01.fact676 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1202 : ¬(Countable (sp27)) :=
  propLogic38 _ _ _ Shared01.fact673 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1203 : FirstCountableTopology (sp27) :=
  propLogic36 _ _ _ Shared01.fact678 Shared00.fact1163 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1204 : SecondCountableTopology (sp27) :=
  propLogic36 _ _ _ Shared01.fact677 Shared00.fact1167 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1205 : BaireSpace (sp27) :=
  propLogic36 _ _ _ Shared01.fact660 Shared00.fact1157 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1206 : T0Space (sp27) :=
  propLogic36 _ _ _ Shared01.fact682 Shared00.fact1174 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1207 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic35 _ _ _ Shared00.fact1270 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1208 : ¬(T1Space (sp37)) :=
  propLogic35 _ _ _ Shared00.fact1273 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1209 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic35 _ _ _ Shared00.fact1262 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1210 : ¬(T2Space (sp37)) :=
  propLogic35 _ _ _ Shared00.fact1275 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1211 : TopologyByExample.DSpace (sp37) :=
  propLogic36 _ _ _ Shared01.fact674 Shared00.fact1257 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1212 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic36 _ _ _ Shared01.fact683 Shared00.fact1277 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1213 : TopologyByExample.SoberSpace (sp37) :=
  propLogic36 _ _ _ Shared01.fact669 Shared00.fact1269 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1214 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic38 _ _ _ Shared01.fact653 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1215 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic38 _ _ _ Shared01.fact681 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1216 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic38 _ _ _ Shared01.fact659 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1217 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic38 _ _ _ Shared01.fact658 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1218 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic38 _ _ _ Shared01.fact670 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1219 : ¬(CompactSpace (sp37)) :=
  propLogic38 _ _ _ Shared01.fact665 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1220 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic38 _ _ _ Shared01.fact657 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1221 : ¬(PrespectralSpace (sp37)) :=
  propLogic38 _ _ _ Shared01.fact666 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1222 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic35 _ _ _ Shared00.fact1252 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1223 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic38 _ _ _ Shared01.fact679 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1224 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic38 _ _ _ Shared01.fact684 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1225 : ¬(Finite (sp37)) :=
  propLogic38 _ _ _ Shared01.fact676 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1226 : ¬(Countable (sp37)) :=
  propLogic38 _ _ _ Shared01.fact673 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1227 : FirstCountableTopology (sp37) :=
  propLogic36 _ _ _ Shared01.fact678 Shared00.fact1260 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1228 : SecondCountableTopology (sp37) :=
  propLogic36 _ _ _ Shared01.fact677 Shared00.fact1267 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1229 : BaireSpace (sp37) :=
  propLogic36 _ _ _ Shared01.fact660 Shared00.fact1247 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1230 : T0Space (sp37) :=
  propLogic36 _ _ _ Shared01.fact682 Shared00.fact1271 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1231 : TopologyByExample.TDSpace (sp65) :=
  propLogic92 _ _ _ Shared03.fact738 Shared02.fact43 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1232 : T1Space (sp65) :=
  propLogic92 _ _ _ Shared03.fact731 Shared03.fact972 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1233 : Nonempty TopologyByExample.MetricFan := by
  have h2616 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h2616
private theorem fact1234 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h2617 : Nonempty TopologyByExample.MetricFan := condition1233
  have _h2618 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic93 _ _ _ Shared02.fact40 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1235 : ¬(T2Space (sp65)) :=
  have _h2621 : Nonempty TopologyByExample.MetricFan := condition1233
  have _h2622 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic35 _ _ _ Shared02.fact45 («conditional_rule.product-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1236 : TopologyByExample.DSpace (sp65) :=
  propLogic92 _ _ _ Shared03.fact732 Shared03.fact997 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1237 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic92 _ _ _ Shared03.fact740 Shared03.fact984 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1238 : TopologyByExample.SoberSpace (sp65) :=
  propLogic92 _ _ _ Shared03.fact728 Shared03.fact983 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1239 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h2631 : Nonempty TopologyByExample.MetricFan := condition1233
  have _h2632 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic35 _ _ _ Shared03.fact975 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1240 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h2635 : Nonempty TopologyByExample.MetricFan := condition1233
  have _h2636 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic103 _ _ _ _ _ Shared03.fact1005 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1241 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h2639 : Nonempty TopologyByExample.MetricFan := condition1233
  have _h2640 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic35 _ _ _ Shared03.fact979 («conditional_rule.product-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1242 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h2643 : Nonempty TopologyByExample.MetricFan := condition1233
  have _h2644 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic35 _ _ _ Shared03.fact978 («conditional_rule.product-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1243 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h2647 : Nonempty TopologyByExample.MetricFan := condition1233
  have _h2648 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic38 _ _ _ Shared03.fact729 («conditional_rule.product-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1244 : ¬(CompactSpace (sp65)) :=
  have _h2651 : Nonempty TopologyByExample.MetricFan := condition1233
  have _h2652 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic38 _ _ _ Shared03.fact726 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1245 : ¬(LocallyCompactSpace (sp65)) :=
  have _h2655 : Nonempty TopologyByExample.MetricFan := condition1233
  have _h2656 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic139 _ _ _ Shared03.fact714 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1246 : ¬(PrespectralSpace (sp65)) :=
  have _h2659 : Nonempty TopologyByExample.MetricFan := condition1233
  have _h2660 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic38 _ _ _ Shared03.fact727 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1247 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  have _h2663 : Nonempty TopologyByExample.MetricFan := condition1233
  have _h2664 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic91 _ _ _ _ _ Shared03.fact988 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1248 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h2667 : Nonempty TopologyByExample.MetricFan := condition1233
  have _h2668 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic35 _ _ _ Shared02.fact41 («conditional_rule.product-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1249 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h2671 : Nonempty TopologyByExample.MetricFan := condition1233
  have _h2672 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic35 _ _ _ Shared03.fact973 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1250 : ¬(Finite (sp65)) :=
  have _h2675 : Nonempty TopologyByExample.MetricFan := condition1233
  have _h2676 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic35 _ _ _ Shared02.fact37 («conditional_rule.product-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1251 : ¬(Countable (sp65)) :=
  have _h2679 : Nonempty TopologyByExample.MetricFan := condition1233
  have _h2680 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic35 _ _ _ Shared02.fact35 («conditional_rule.product-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1252 : FirstCountableTopology (sp65) :=
  propLogic92 _ _ _ Shared03.fact734 Shared03.fact1000 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1253 : SecondCountableTopology (sp65) :=
  propLogic92 _ _ _ Shared03.fact737 Shared03.fact999 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1254 : BaireSpace (sp65) :=
  have _h2687 : Nonempty TopologyByExample.MetricFan := condition1233
  have _h2688 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic90 _ _ _ _ _ _ _ Shared03.fact720 Shared03.fact982 Shared03.fact984 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1255 : T0Space (sp65) :=
  propLogic92 _ _ _ Shared03.fact739 Shared03.fact1009 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1256 : TopologyByExample.TDSpace (sp7) :=
  propLogic0 _ _ fact1183 («conditional_rule.open-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1257 : Nonempty (sp27) := by
  have h2696 : Nonempty TopologyByExample.KTopology := condition536
  let : Nonempty TopologyByExample.KTopology := h2696
  have h2695 : Nonempty (sp27) := inferInstance
  exact h2695
private theorem fact1258 : ¬(T1Space (sp7)) :=
  have _h2697 : Nonempty (sp27) := condition1257
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact1259 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2700 : Nonempty (sp27) := condition1257
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact1260 : ¬(T2Space (sp7)) :=
  have _h2703 : Nonempty (sp27) := condition1257
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact1261 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic2 _ _ fact1187 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact1262 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic2 _ _ fact1188 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact1263 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic2 _ _ fact1189 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact1264 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic2 _ _ fact1190 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact1265 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic2 _ _ fact1191 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact1266 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic2 _ _ fact1192 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact1267 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic2 _ _ fact1193 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact1268 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic2 _ _ fact1194 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact1269 : CompactSpace (sp7) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact1270 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic2 _ _ fact1196 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact1271 : ¬(PrespectralSpace (sp7)) :=
  propLogic2 _ _ fact1197 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact1272 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic2 _ _ fact1198 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact1273 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic2 _ _ fact1199 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact1274 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2732 : Nonempty (sp27) := condition1257
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact1275 : ¬(Finite (sp7)) :=
  propLogic2 _ _ fact1201 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact1276 : ¬(Countable (sp7)) :=
  propLogic2 _ _ fact1202 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact1277 : FirstCountableTopology (sp7) :=
  propLogic0 _ _ fact1203 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact1278 : SecondCountableTopology (sp7) :=
  propLogic0 _ _ fact1204 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact1279 : BaireSpace (sp7) :=
  propLogic0 _ _ fact1205 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact1280 : T0Space (sp7) :=
  propLogic0 _ _ fact1206 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact1281 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic2 _ _ fact1207 («conditional_rule.open-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1282 : Nonempty (sp37) := by
  have h2750 : Nonempty TopologyByExample.KTopology := condition536
  let : Nonempty TopologyByExample.KTopology := h2750
  have h2749 : Nonempty (sp37) := inferInstance
  exact h2749
private theorem fact1283 : ¬(T1Space (sp14)) :=
  have _h2751 : Nonempty (sp37) := condition1282
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact1284 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2754 : Nonempty (sp37) := condition1282
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact1285 : ¬(T2Space (sp14)) :=
  have _h2757 : Nonempty (sp37) := condition1282
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact1286 : TopologyByExample.DSpace (sp14) :=
  propLogic0 _ _ fact1211 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact1287 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic0 _ _ fact1212 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact1288 : TopologyByExample.SoberSpace (sp14) :=
  propLogic0 _ _ fact1213 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact1289 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic2 _ _ fact1214 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact1290 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic2 _ _ fact1215 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact1291 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic2 _ _ fact1216 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact1292 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic2 _ _ fact1217 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact1293 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic2 _ _ fact1218 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact1294 : CompactSpace (sp14) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact1295 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic2 _ _ fact1220 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact1296 : ¬(PrespectralSpace (sp14)) :=
  propLogic2 _ _ fact1221 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact1297 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic2 _ _ fact1222 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact1298 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic2 _ _ fact1223 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact1299 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2786 : Nonempty (sp37) := condition1282
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1300 : ¬(Finite (sp14)) :=
  propLogic2 _ _ fact1225 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact1301 : ¬(Countable (sp14)) :=
  propLogic2 _ _ fact1226 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact1302 : FirstCountableTopology (sp14) :=
  propLogic0 _ _ fact1227 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact1303 : SecondCountableTopology (sp14) :=
  propLogic0 _ _ fact1228 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact1304 : BaireSpace (sp14) :=
  propLogic0 _ _ fact1229 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact1305 : T0Space (sp14) :=
  propLogic0 _ _ fact1230 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact1306 : TopologyByExample.TDSpace (sp32) :=
  propLogic0 _ _ fact1231 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1307 : Nonempty (sp65) := by
  have h2804 : Nonempty TopologyByExample.MetricFan := condition1233
  let : Nonempty TopologyByExample.MetricFan := h2804
  have h2805 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2805
  have h2803 : Nonempty (sp65) := inferInstance
  exact h2803
private theorem fact1308 : ¬(T1Space (sp32)) :=
  have _h2806 : Nonempty (sp65) := condition1307
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact1309 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2809 : Nonempty (sp65) := condition1307
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact1310 : ¬(T2Space (sp32)) :=
  have _h2812 : Nonempty (sp65) := condition1307
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact1311 : TopologyByExample.DSpace (sp32) :=
  propLogic0 _ _ fact1236 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact1312 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic0 _ _ fact1237 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact1313 : TopologyByExample.SoberSpace (sp32) :=
  propLogic0 _ _ fact1238 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact1314 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic2 _ _ fact1239 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact1315 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic2 _ _ fact1240 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact1316 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic2 _ _ fact1241 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact1317 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic2 _ _ fact1242 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact1318 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic2 _ _ fact1243 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact1319 : CompactSpace (sp32) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact1320 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic2 _ _ fact1245 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact1321 : ¬(PrespectralSpace (sp32)) :=
  propLogic2 _ _ fact1246 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact1322 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic2 _ _ fact1247 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact1323 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic2 _ _ fact1248 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact1324 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2841 : Nonempty (sp65) := condition1307
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1325 : ¬(Finite (sp32)) :=
  propLogic2 _ _ fact1250 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact1326 : ¬(Countable (sp32)) :=
  propLogic2 _ _ fact1251 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact1327 : FirstCountableTopology (sp32) :=
  propLogic0 _ _ fact1252 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact1328 : SecondCountableTopology (sp32) :=
  propLogic0 _ _ fact1253 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact1329 : BaireSpace (sp32) :=
  propLogic0 _ _ fact1254 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact1330 : T0Space (sp32) :=
  propLogic0 _ _ fact1255 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact1331 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp61)) :=
  propLogic0 _ _ fact53 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1332 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp35)) :=
  propLogic0 _ _ fact399 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1333 : ¬(TopologyByExample.TDSpace (sp59)) :=
  have _h2860 : Nonempty (sp81) := condition24
  have _h2861 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  propLogic41 _ _ _ Shared03.fact267 («conditional_rule.product-t-d» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1334 : ¬(T1Space (sp59)) :=
  have _h2864 : Nonempty (sp81) := condition24
  have _h2865 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  propLogic41 _ _ _ Shared03.fact1157 («conditional_rule.product-t1» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1335 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h2868 : Nonempty (sp81) := condition24
  have _h2869 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  propLogic82 _ _ _ Shared03.fact655 («conditional_rule.product-kc-space-factors» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1336 : ¬(T2Space (sp59)) :=
  have _h2872 : Nonempty (sp81) := condition24
  have _h2873 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  propLogic34 _ _ _ Shared03.fact659 («conditional_rule.product-t2» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1337 : TopologyByExample.DSpace (sp59) :=
  propLogic18 _ _ _ Shared03.fact417 Shared03.fact927 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1338 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic18 _ _ _ Shared03.fact660 Shared03.fact949 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1339 : TopologyByExample.SoberSpace (sp59) :=
  propLogic18 _ _ _ Shared03.fact658 Shared03.fact948 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1340 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h2882 : Nonempty (sp81) := condition24
  have _h2883 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  propLogic34 _ _ _ Shared03.fact648 («conditional_rule.product-alexandrov» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1341 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h2886 : Nonempty (sp81) := condition24
  have _h2887 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  propLogic50 _ _ _ _ _ Shared03.fact656 («conditional_rule.product-scott-transfers» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1342 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h2890 : Nonempty (sp81) := condition24
  have _h2891 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  propLogic34 _ _ _ Shared03.fact647 («conditional_rule.product-b-space» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1343 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h2894 : Nonempty (sp81) := condition24
  have _h2895 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  propLogic34 _ _ _ Shared03.fact652 («conditional_rule.product-c-space» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1344 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic18 _ _ _ Shared03.fact401 Shared03.fact297 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1345 : ¬(CompactSpace (sp59)) :=
  have _h2900 : Nonempty (sp81) := condition24
  have _h2901 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  propLogic34 _ _ _ Shared03.fact388 («conditional_rule.product-compact» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1346 : LocallyCompactSpace (sp59) :=
  propLogic18 _ _ _ Shared03.fact400 Shared03.fact296 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1347 : ¬(PrespectralSpace (sp59)) :=
  have _h2906 : Nonempty (sp81) := condition24
  have _h2907 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  propLogic34 _ _ _ Shared03.fact392 («conditional_rule.product-compact-open-basis» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1348 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h2910 : Nonempty (sp81) := condition24
  have _h2911 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  propLogic81 _ _ _ _ _ Shared03.fact382 («conditional_rule.product-coherent-transfers» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1349 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h2914 : Nonempty (sp81) := condition24
  have _h2915 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  propLogic34 _ _ _ Shared03.fact430 («conditional_rule.product-noetherian» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1350 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h2918 : Nonempty (sp81) := condition24
  have _h2919 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  propLogic34 _ _ _ Shared03.fact661 («conditional_rule.product-zero-dimensional» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1351 : ¬(Finite (sp59)) :=
  have _h2922 : Nonempty (sp81) := condition24
  have _h2923 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  propLogic34 _ _ _ Shared03.fact653 («conditional_rule.product-finite» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1352 : ¬(Countable (sp59)) :=
  have _h2926 : Nonempty (sp81) := condition24
  have _h2927 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  propLogic34 _ _ _ Shared03.fact408 («conditional_rule.product-countable» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1353 : FirstCountableTopology (sp59) :=
  propLogic18 _ _ _ Shared03.fact654 Shared03.fact1002 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1354 : SecondCountableTopology (sp59) :=
  propLogic18 _ _ _ Shared03.fact657 Shared03.fact1001 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1355 : BaireSpace (sp59) :=
  have _h2934 : Nonempty (sp81) := condition24
  have _h2935 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  propLogic84 _ _ _ _ _ _ _ Shared03.fact650 Shared03.fact296 Shared03.fact949 («conditional_rule.product-baire-transfers» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1356 : T0Space (sp59) :=
  propLogic18 _ _ _ Shared03.fact446 Shared03.fact266 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1357 : TopologyByExample.TDSpace (sp64) :=
  propLogic29 _ _ Shared03.fact651 («conditional_rule.closed-extension-t-d» (X := (sp81)))
private theorem fact1358 : ¬(T1Space (sp64)) :=
  have _h2942 : Nonempty (sp81) := condition24
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (sp81)))
private theorem fact1359 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2945 : Nonempty (sp81) := condition24
  propLogic31 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp81)))
private theorem fact1360 : ¬(T2Space (sp64)) :=
  have _h2948 : Nonempty (sp81) := condition24
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (sp81)))
private theorem fact1361 : TopologyByExample.DSpace (sp64) :=
  propLogic29 _ _ Shared03.fact417 («conditional_rule.closed-extension-d-space» (X := (sp81)))
private theorem fact1362 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic29 _ _ Shared03.fact660 («conditional_rule.closed-extension-well-filtered» (X := (sp81)))
private theorem fact1363 : TopologyByExample.SoberSpace (sp64) :=
  propLogic29 _ _ Shared03.fact658 («conditional_rule.closed-extension-sober» (X := (sp81)))
private theorem fact1364 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic26 _ _ Shared03.fact648 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp81)))
private theorem fact1365 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic136 _ _ _ Shared03.fact656 («conditional_rule.closed-extension-scott» (X := (sp81)))
private theorem fact1366 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic27 _ _ Shared03.fact647 («conditional_rule.closed-extension-b-space» (X := (sp81)))
private theorem fact1367 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic27 _ _ Shared03.fact652 («conditional_rule.closed-extension-c-space» (X := (sp81)))
private theorem fact1368 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic29 _ _ Shared03.fact401 («conditional_rule.closed-extension-core-compact» (X := (sp81)))
private theorem fact1369 : ¬(CompactSpace (sp64)) :=
  propLogic27 _ _ Shared03.fact388 («conditional_rule.closed-extension-compact» (X := (sp81)))
private theorem fact1370 : LocallyCompactSpace (sp64) :=
  propLogic29 _ _ Shared03.fact400 («conditional_rule.closed-extension-locally-compact» (X := (sp81)))
private theorem fact1371 : ¬(PrespectralSpace (sp64)) :=
  propLogic27 _ _ Shared03.fact392 («conditional_rule.closed-extension-compact-open-basis» (X := (sp81)))
private theorem fact1372 : ¬(TopologyByExample.CoherentSpace (sp64)) :=
  propLogic27 _ _ Shared03.fact382 («conditional_rule.closed-extension-coherent» (X := (sp81)))
private theorem fact1373 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic27 _ _ Shared03.fact430 («conditional_rule.closed-extension-noetherian» (X := (sp81)))
private theorem fact1374 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2977 : Nonempty (sp81) := condition24
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp81)))
private theorem fact1375 : ¬(Finite (sp64)) :=
  propLogic27 _ _ Shared03.fact653 («conditional_rule.closed-extension-finite» (X := (sp81)))
private theorem fact1376 : ¬(Countable (sp64)) :=
  propLogic27 _ _ Shared03.fact408 («conditional_rule.closed-extension-countable» (X := (sp81)))
private theorem fact1377 : FirstCountableTopology (sp64) :=
  propLogic29 _ _ Shared03.fact654 («conditional_rule.closed-extension-first-countable» (X := (sp81)))
private theorem fact1378 : SecondCountableTopology (sp64) :=
  propLogic29 _ _ Shared03.fact657 («conditional_rule.closed-extension-second-countable» (X := (sp81)))
private theorem fact1379 : BaireSpace (sp64) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp81)))
private theorem fact1380 : T0Space (sp64) :=
  propLogic29 _ _ Shared03.fact446 («conditional_rule.closed-extension-t0» (X := (sp81)))
private theorem fact1381 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic2 _ _ fact450 («conditional_rule.closed-extension-t-d» (X := (sp11)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1382 : Nonempty (CofiniteTopology ℕ) := by
  have h2997 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2997
  have h2996 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2997
    exact (inferInstance))
  exact h2996
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1383 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h2998 : Nonempty (CofiniteTopology ℕ) := condition1382
  let : Nonempty (CofiniteTopology ℕ) := h2998
  have h2999 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  let : Nonempty TopologyByExample.NatTopScottSpace := h2999
  have h2995 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2995
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1384 : Nonempty (sp11) := by
  have h3000 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1383
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3000
  have h2994 : Nonempty (sp11) := inferInstance
  exact h2994
private theorem fact1385 : ¬(T1Space (sp2)) :=
  have _h3001 : Nonempty (sp11) := condition1384
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (sp11)))
private theorem fact1386 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h3004 : Nonempty (sp11) := condition1384
  propLogic31 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp11)))
private theorem fact1387 : ¬(T2Space (sp2)) :=
  have _h3007 : Nonempty (sp11) := condition1384
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (sp11)))
private theorem fact1388 : TopologyByExample.DSpace (sp2) :=
  propLogic0 _ _ fact455 («conditional_rule.closed-extension-d-space» (X := (sp11)))
private theorem fact1389 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic2 _ _ fact456 («conditional_rule.closed-extension-well-filtered» (X := (sp11)))
private theorem fact1390 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic2 _ _ fact457 («conditional_rule.closed-extension-sober» (X := (sp11)))
private theorem fact1391 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic6 _ _ fact458 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp11)))
private theorem fact1392 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic39 _ _ _ fact459 («conditional_rule.closed-extension-scott» (X := (sp11)))
private theorem fact1393 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic2 _ _ fact460 («conditional_rule.closed-extension-b-space» (X := (sp11)))
private theorem fact1394 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic2 _ _ fact461 («conditional_rule.closed-extension-c-space» (X := (sp11)))
private theorem fact1395 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic0 _ _ fact463 («conditional_rule.closed-extension-core-compact» (X := (sp11)))
private theorem fact1396 : ¬(CompactSpace (sp2)) :=
  propLogic2 _ _ fact467 («conditional_rule.closed-extension-compact» (X := (sp11)))
private theorem fact1397 : LocallyCompactSpace (sp2) :=
  propLogic0 _ _ fact469 («conditional_rule.closed-extension-locally-compact» (X := (sp11)))
private theorem fact1398 : PrespectralSpace (sp2) :=
  propLogic0 _ _ fact471 («conditional_rule.closed-extension-compact-open-basis» (X := (sp11)))
private theorem fact1399 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic2 _ _ fact473 («conditional_rule.closed-extension-coherent» (X := (sp11)))
private theorem fact1400 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic2 _ _ fact475 («conditional_rule.closed-extension-noetherian» (X := (sp11)))
private theorem fact1401 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h3036 : Nonempty (sp11) := condition1384
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp11)))
private theorem fact1402 : ¬(Finite (sp2)) :=
  propLogic2 _ _ fact477 («conditional_rule.closed-extension-finite» (X := (sp11)))
private theorem fact1403 : ¬(Countable (sp2)) :=
  propLogic2 _ _ fact479 («conditional_rule.closed-extension-countable» (X := (sp11)))
private theorem fact1404 : FirstCountableTopology (sp2) :=
  propLogic0 _ _ fact481 («conditional_rule.closed-extension-first-countable» (X := (sp11)))
private theorem fact1405 : SecondCountableTopology (sp2) :=
  propLogic0 _ _ fact483 («conditional_rule.closed-extension-second-countable» (X := (sp11)))
private theorem fact1406 : BaireSpace (sp2) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp11)))
private theorem fact1407 : T0Space (sp2) :=
  propLogic0 _ _ fact486 («conditional_rule.closed-extension-t0» (X := (sp11)))
private theorem fact1408 : TopologyByExample.TDSpace (sp13) :=
  propLogic0 _ _ fact487 («conditional_rule.closed-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1409 : Nonempty (sp38) := by
  have h3054 : Nonempty TopologyByExample.KhalimskyLine := condition464
  let : Nonempty TopologyByExample.KhalimskyLine := h3054
  have h3053 : Nonempty (sp38) := inferInstance
  exact h3053
private theorem fact1410 : ¬(T1Space (sp13)) :=
  have _h3055 : Nonempty (sp38) := condition1409
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1411 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h3058 : Nonempty (sp38) := condition1409
  propLogic31 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1412 : ¬(T2Space (sp13)) :=
  have _h3061 : Nonempty (sp38) := condition1409
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1413 : TopologyByExample.DSpace (sp13) :=
  propLogic0 _ _ fact491 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1414 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic2 _ _ fact492 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1415 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic2 _ _ fact493 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1416 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic6 _ _ fact494 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1417 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic39 _ _ _ fact495 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1418 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic2 _ _ fact496 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1419 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic2 _ _ fact497 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1420 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic0 _ _ fact498 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1421 : ¬(CompactSpace (sp13)) :=
  propLogic2 _ _ fact499 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1422 : LocallyCompactSpace (sp13) :=
  propLogic0 _ _ fact500 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1423 : PrespectralSpace (sp13) :=
  propLogic0 _ _ fact501 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1424 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic2 _ _ fact502 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1425 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic2 _ _ fact503 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1426 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h3090 : Nonempty (sp38) := condition1409
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1427 : ¬(Finite (sp13)) :=
  propLogic2 _ _ fact505 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1428 : ¬(Countable (sp13)) :=
  propLogic2 _ _ fact506 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1429 : FirstCountableTopology (sp13) :=
  propLogic0 _ _ fact507 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1430 : SecondCountableTopology (sp13) :=
  propLogic0 _ _ fact508 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1431 : BaireSpace (sp13) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1432 : T0Space (sp13) :=
  propLogic0 _ _ fact510 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1433 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic44 _ _ _ Shared03.fact267 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1434 : ¬(T1Space (sp26)) :=
  propLogic44 _ _ _ Shared03.fact1157 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1435 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic44 _ _ _ Shared03.fact1327 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1436 : ¬(T2Space (sp26)) :=
  propLogic44 _ _ _ Shared03.fact1343 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1437 : TopologyByExample.DSpace (sp26) :=
  propLogic48 _ _ _ Shared03.fact927 fact454 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1438 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic92 _ _ _ Shared02.fact756 Shared03.fact984 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1439 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic48 _ _ _ Shared03.fact949 fact1438 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1440 : TopologyByExample.SoberSpace (sp60) :=
  propLogic92 _ _ _ Shared02.fact753 Shared03.fact983 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1441 : TopologyByExample.SoberSpace (sp26) :=
  propLogic48 _ _ _ Shared03.fact948 fact1440 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1442 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic44 _ _ _ Shared03.fact268 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1443 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h3126 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3127 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic103 _ _ _ _ _ Shared03.fact1005 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1444 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic46 _ _ _ fact1443 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1445 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h3132 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3133 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic35 _ _ _ Shared03.fact979 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1446 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic46 _ _ _ fact1445 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1447 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h3138 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3139 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic35 _ _ _ Shared03.fact978 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1448 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic46 _ _ _ fact1447 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1449 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic48 _ _ _ Shared03.fact297 fact462 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1450 : ¬(CompactSpace (sp26)) :=
  propLogic46 _ _ _ fact466 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1451 : LocallyCompactSpace (sp26) :=
  propLogic48 _ _ _ Shared03.fact296 fact468 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1452 : PrespectralSpace (sp26) :=
  propLogic48 _ _ _ Shared03.fact993 fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1453 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic46 _ _ _ fact472 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1454 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic46 _ _ _ fact474 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1455 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic44 _ _ _ Shared03.fact1348 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1456 : ¬(Finite (sp26)) :=
  propLogic44 _ _ _ Shared03.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1457 : ¬(Countable (sp26)) :=
  propLogic46 _ _ _ fact478 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1458 : FirstCountableTopology (sp26) :=
  propLogic48 _ _ _ Shared03.fact1002 fact480 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1459 : SecondCountableTopology (sp26) :=
  propLogic48 _ _ _ Shared03.fact1001 fact482 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1460 : BaireSpace (sp60) :=
  have _h3166 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3167 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic90 _ _ _ _ _ _ _ Shared03.fact1628 Shared03.fact982 Shared03.fact984 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1461 : BaireSpace (sp26) :=
  propLogic48 _ _ _ Shared02.fact761 fact1460 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1462 : T0Space (sp26) :=
  propLogic48 _ _ _ Shared03.fact266 fact485 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1463 : TopologyByExample.TDSpace (sp60) :=
  propLogic92 _ _ _ Shared02.fact754 Shared02.fact43 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1464 : ¬(T1Space (sp60)) :=
  have _h3175 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3176 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic38 _ _ _ Shared03.fact1606 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1465 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3179 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3180 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic93 _ _ _ Shared02.fact40 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1466 : ¬(T2Space (sp60)) :=
  have _h3183 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3184 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic35 _ _ _ Shared02.fact45 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1467 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h3187 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3188 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic35 _ _ _ Shared03.fact975 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1468 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3191 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3192 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic35 _ _ _ Shared03.fact973 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1469 : ¬(Finite (sp60)) :=
  have _h3195 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3196 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic35 _ _ _ Shared02.fact37 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1470 : TopologyByExample.TDSpace (sp68) :=
  propLogic79 _ _ _ Shared01.fact680 Shared03.fact761 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1471 : ¬(T1Space (sp68)) :=
  propLogic41 _ _ _ Shared03.fact762 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1472 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic41 _ _ _ Shared03.fact755 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1473 : ¬(T2Space (sp68)) :=
  propLogic41 _ _ _ Shared03.fact763 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1474 : ¬(TopologyByExample.DSpace (sp68)) :=
  propLogic41 _ _ _ Shared03.fact752 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1475 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic41 _ _ _ Shared03.fact759 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1476 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic41 _ _ _ Shared03.fact760 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1477 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic34 _ _ _ Shared01.fact653 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1478 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic34 _ _ _ Shared01.fact681 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1479 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic34 _ _ _ Shared01.fact659 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1480 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic34 _ _ _ Shared01.fact658 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1481 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic34 _ _ _ Shared01.fact670 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1482 : ¬(CompactSpace (sp68)) :=
  propLogic34 _ _ _ Shared01.fact665 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1483 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic34 _ _ _ Shared01.fact657 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1484 : ¬(PrespectralSpace (sp68)) :=
  propLogic34 _ _ _ Shared01.fact666 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1485 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic79 _ _ _ Shared01.fact662 Shared03.fact746 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1486 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic34 _ _ _ Shared01.fact679 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1487 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic34 _ _ _ Shared01.fact684 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1488 : ¬(Finite (sp68)) :=
  propLogic34 _ _ _ Shared01.fact676 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1489 : ¬(Countable (sp68)) :=
  propLogic34 _ _ _ Shared01.fact673 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1490 : FirstCountableTopology (sp68) :=
  propLogic79 _ _ _ Shared01.fact678 Shared03.fact754 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1491 : SecondCountableTopology (sp68) :=
  propLogic79 _ _ _ Shared01.fact677 Shared03.fact757 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1492 : BaireSpace (sp68) :=
  propLogic79 _ _ _ Shared01.fact660 Shared03.fact743 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1493 : T0Space (sp68) :=
  propLogic79 _ _ _ Shared01.fact682 Shared03.fact758 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1494 : TopologyByExample.TDSpace (sp34) :=
  propLogic0 _ _ fact1470 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1495 : Nonempty (sp68) := by
  have h3250 : Nonempty TopologyByExample.KTopology := condition536
  let : Nonempty TopologyByExample.KTopology := h3250
  have h3249 : Nonempty (sp68) := inferInstance
  exact h3249
private theorem fact1496 : ¬(T1Space (sp34)) :=
  have _h3251 : Nonempty (sp68) := condition1495
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact1497 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h3254 : Nonempty (sp68) := condition1495
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact1498 : ¬(T2Space (sp34)) :=
  have _h3257 : Nonempty (sp68) := condition1495
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact1499 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic2 _ _ fact1474 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact1500 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic2 _ _ fact1475 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact1501 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic2 _ _ fact1476 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact1502 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic2 _ _ fact1477 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact1503 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic2 _ _ fact1478 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact1504 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic2 _ _ fact1479 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact1505 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic2 _ _ fact1480 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact1506 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic2 _ _ fact1481 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact1507 : CompactSpace (sp34) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact1508 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic2 _ _ fact1483 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact1509 : ¬(PrespectralSpace (sp34)) :=
  propLogic2 _ _ fact1484 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact1510 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic0 _ _ fact1485 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact1511 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic2 _ _ fact1486 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact1512 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h3286 : Nonempty (sp68) := condition1495
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1513 : ¬(Finite (sp34)) :=
  propLogic2 _ _ fact1488 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact1514 : ¬(Countable (sp34)) :=
  propLogic2 _ _ fact1489 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact1515 : FirstCountableTopology (sp34) :=
  propLogic0 _ _ fact1490 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact1516 : SecondCountableTopology (sp34) :=
  propLogic0 _ _ fact1491 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact1517 : BaireSpace (sp34) :=
  propLogic0 _ _ fact1492 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact1518 : T0Space (sp34) :=
  propLogic0 _ _ fact1493 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact1519 : TopologyByExample.TDSpace (sp23) :=
  propLogic48 _ _ _ Shared03.fact738 Shared03.fact1056 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1520 : ¬(T1Space (sp23)) :=
  propLogic46 _ _ _ Shared03.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1521 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic46 _ _ _ Shared03.fact1046 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1522 : ¬(T2Space (sp23)) :=
  propLogic46 _ _ _ Shared03.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1523 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic46 _ _ _ Shared03.fact1040 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1524 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic46 _ _ _ Shared03.fact1062 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1525 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic46 _ _ _ Shared03.fact1053 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1526 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic44 _ _ _ Shared03.fact715 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1527 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic44 _ _ _ Shared03.fact736 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1528 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic44 _ _ _ Shared03.fact718 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1529 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic44 _ _ _ Shared03.fact717 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1530 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic44 _ _ _ Shared03.fact729 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1531 : ¬(CompactSpace (sp23)) :=
  propLogic44 _ _ _ Shared03.fact726 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1532 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic44 _ _ _ Shared03.fact714 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1533 : ¬(PrespectralSpace (sp23)) :=
  propLogic44 _ _ _ Shared03.fact727 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1534 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic46 _ _ _ Shared03.fact1025 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1535 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic44 _ _ _ Shared03.fact735 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1536 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic46 _ _ _ Shared03.fact1070 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1537 : ¬(Finite (sp23)) :=
  propLogic44 _ _ _ Shared03.fact733 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1538 : Countable (sp23) :=
  propLogic48 _ _ _ Shared03.fact730 Shared03.fact1038 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1539 : FirstCountableTopology (sp23) :=
  propLogic48 _ _ _ Shared03.fact734 Shared03.fact1043 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1540 : SecondCountableTopology (sp23) :=
  propLogic48 _ _ _ Shared03.fact737 Shared03.fact1051 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1541 : BaireSpace (sp23) :=
  propLogic48 _ _ _ Shared03.fact720 Shared03.fact1022 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1542 : T0Space (sp23) :=
  propLogic48 _ _ _ Shared03.fact739 Shared03.fact1057 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1543 : TopologyByExample.TDSpace (sp76) :=
  propLogic0 _ _ Shared03.fact738 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MetricFan)))
private theorem fact1544 : ¬(T1Space (sp76)) :=
  have _h3351 : Nonempty TopologyByExample.MetricFan := condition1233
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MetricFan)))
private theorem fact1545 : ¬(TopologyByExample.KCSpace (sp76)) :=
  have _h3354 : Nonempty TopologyByExample.MetricFan := condition1233
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1546 : ¬(T2Space (sp76)) :=
  have _h3357 : Nonempty TopologyByExample.MetricFan := condition1233
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MetricFan)))
private theorem fact1547 : TopologyByExample.DSpace (sp76) :=
  propLogic0 _ _ Shared03.fact732 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1548 : TopologyByExample.WellFilteredSpace (sp76) :=
  propLogic0 _ _ Shared03.fact740 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MetricFan)))
private theorem fact1549 : TopologyByExample.SoberSpace (sp76) :=
  propLogic0 _ _ Shared03.fact728 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MetricFan)))
private theorem fact1550 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic2 _ _ Shared03.fact715 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MetricFan)))
private theorem fact1551 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic2 _ _ Shared03.fact736 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MetricFan)))
private theorem fact1552 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic2 _ _ Shared03.fact718 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1553 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic2 _ _ Shared03.fact717 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1554 : ¬(TopologyByExample.CoreCompactSpace (sp76)) :=
  propLogic2 _ _ Shared03.fact729 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1555 : CompactSpace (sp76) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1556 : ¬(LocallyCompactSpace (sp76)) :=
  propLogic2 _ _ Shared03.fact714 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1557 : ¬(PrespectralSpace (sp76)) :=
  propLogic2 _ _ Shared03.fact727 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MetricFan)))
private theorem fact1558 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic0 _ _ Shared03.fact724 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MetricFan)))
private theorem fact1559 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic2 _ _ Shared03.fact735 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MetricFan)))
private theorem fact1560 : ¬(ZeroDimensionalSpace (sp76)) :=
  have _h3386 : Nonempty TopologyByExample.MetricFan := condition1233
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem fact1561 : ¬(Finite (sp76)) :=
  propLogic2 _ _ Shared03.fact733 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MetricFan)))
private theorem fact1562 : Countable (sp76) :=
  propLogic0 _ _ Shared03.fact730 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1563 : FirstCountableTopology (sp76) :=
  propLogic0 _ _ Shared03.fact734 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1564 : SecondCountableTopology (sp76) :=
  propLogic0 _ _ Shared03.fact737 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1565 : BaireSpace (sp76) :=
  propLogic0 _ _ Shared03.fact720 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MetricFan)))
private theorem fact1566 : T0Space (sp76) :=
  propLogic0 _ _ Shared03.fact739 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact1567 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic2 _ _ fact580 («conditional_rule.closed-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1568 : Nonempty (sp15) := by
  have h3404 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  let : Nonempty TopologyByExample.NatTopScottSpace := h3404
  have h3403 : Nonempty (sp15) := inferInstance
  exact h3403
private theorem fact1569 : ¬(T1Space (sp3)) :=
  have _h3405 : Nonempty (sp15) := condition1568
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact1570 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h3408 : Nonempty (sp15) := condition1568
  propLogic31 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact1571 : ¬(T2Space (sp3)) :=
  have _h3411 : Nonempty (sp15) := condition1568
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact1572 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic2 _ _ fact585 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1573 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic2 _ _ fact587 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1574 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic2 _ _ fact589 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1575 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic6 _ _ fact590 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1576 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic39 _ _ _ fact592 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1577 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic2 _ _ fact594 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1578 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic2 _ _ fact596 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1579 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic0 _ _ fact598 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1580 : ¬(CompactSpace (sp3)) :=
  propLogic2 _ _ fact600 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1581 : LocallyCompactSpace (sp3) :=
  propLogic0 _ _ fact602 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1582 : PrespectralSpace (sp3) :=
  propLogic0 _ _ fact604 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1583 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic0 _ _ fact606 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1584 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic2 _ _ fact608 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1585 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h3440 : Nonempty (sp15) := condition1568
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1586 : ¬(Finite (sp3)) :=
  propLogic2 _ _ fact610 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1587 : Countable (sp3) :=
  propLogic0 _ _ fact612 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1588 : FirstCountableTopology (sp3) :=
  propLogic0 _ _ fact614 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1589 : SecondCountableTopology (sp3) :=
  propLogic0 _ _ fact616 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1590 : BaireSpace (sp3) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1591 : T0Space (sp3) :=
  propLogic0 _ _ fact620 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1592 : TopologyByExample.TDSpace (sp19) :=
  propLogic0 _ _ fact621 («conditional_rule.closed-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1593 : Nonempty (sp48) := by
  have h3458 : Nonempty TopologyByExample.KhalimskyLine := condition464
  let : Nonempty TopologyByExample.KhalimskyLine := h3458
  have h3457 : Nonempty (sp48) := inferInstance
  exact h3457
private theorem fact1594 : ¬(T1Space (sp19)) :=
  have _h3459 : Nonempty (sp48) := condition1593
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1595 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h3462 : Nonempty (sp48) := condition1593
  propLogic31 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1596 : ¬(T2Space (sp19)) :=
  have _h3465 : Nonempty (sp48) := condition1593
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1597 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic2 _ _ fact584 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1598 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic2 _ _ fact586 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1599 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic2 _ _ fact588 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1600 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic6 _ _ fact625 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1601 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic39 _ _ _ fact591 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1602 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic2 _ _ fact593 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1603 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic2 _ _ fact595 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1604 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic0 _ _ fact597 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1605 : ¬(CompactSpace (sp19)) :=
  propLogic2 _ _ fact599 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1606 : LocallyCompactSpace (sp19) :=
  propLogic0 _ _ fact601 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1607 : PrespectralSpace (sp19) :=
  propLogic0 _ _ fact603 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1608 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic0 _ _ fact605 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1609 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic2 _ _ fact607 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1610 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h3494 : Nonempty (sp48) := condition1593
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1611 : ¬(Finite (sp19)) :=
  propLogic2 _ _ fact627 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1612 : Countable (sp19) :=
  propLogic0 _ _ fact611 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1613 : FirstCountableTopology (sp19) :=
  propLogic0 _ _ fact613 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1614 : SecondCountableTopology (sp19) :=
  propLogic0 _ _ fact615 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1615 : BaireSpace (sp19) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1616 : T0Space (sp19) :=
  propLogic0 _ _ fact619 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1617 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic2 _ _ fact628 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1618 : ¬(T1Space (sp16)) :=
  have _h3511 : Nonempty (sp45) := condition704
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1619 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h3514 : Nonempty (sp45) := condition704
  propLogic31 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1620 : ¬(T2Space (sp16)) :=
  have _h3517 : Nonempty (sp45) := condition704
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1621 : TopologyByExample.DSpace (sp16) :=
  propLogic0 _ _ fact632 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1622 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic2 _ _ fact633 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1623 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic2 _ _ fact634 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1624 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic6 _ _ fact635 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1625 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic39 _ _ _ fact636 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1626 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic2 _ _ fact637 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1627 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic2 _ _ fact638 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1628 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic0 _ _ fact639 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1629 : ¬(CompactSpace (sp16)) :=
  propLogic2 _ _ fact640 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1630 : LocallyCompactSpace (sp16) :=
  propLogic0 _ _ fact641 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1631 : PrespectralSpace (sp16) :=
  propLogic0 _ _ fact642 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1632 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic0 _ _ fact643 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1633 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic2 _ _ fact644 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1634 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h3546 : Nonempty (sp45) := condition704
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1635 : ¬(Finite (sp16)) :=
  propLogic2 _ _ fact646 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1636 : Countable (sp16) :=
  propLogic0 _ _ fact647 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1637 : FirstCountableTopology (sp16) :=
  propLogic0 _ _ fact648 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1638 : SecondCountableTopology (sp16) :=
  propLogic0 _ _ fact649 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1639 : BaireSpace (sp16) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1640 : T0Space (sp16) :=
  propLogic0 _ _ fact651 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1641 : TopologyByExample.TDSpace (sp50) :=
  propLogic0 _ _ fact652 («conditional_rule.closed-extension-t-d» (X := (sp78)))
private theorem fact1642 : ¬(T1Space (sp50)) :=
  have _h3563 : Nonempty (sp78) := condition729
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (sp78)))
private theorem fact1643 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3566 : Nonempty (sp78) := condition729
  propLogic31 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp78)))
private theorem fact1644 : ¬(T2Space (sp50)) :=
  have _h3569 : Nonempty (sp78) := condition729
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (sp78)))
private theorem fact1645 : TopologyByExample.DSpace (sp50) :=
  propLogic0 _ _ fact656 («conditional_rule.closed-extension-d-space» (X := (sp78)))
private theorem fact1646 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic2 _ _ fact657 («conditional_rule.closed-extension-well-filtered» (X := (sp78)))
private theorem fact1647 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic2 _ _ fact658 («conditional_rule.closed-extension-sober» (X := (sp78)))
private theorem fact1648 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic6 _ _ fact659 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp78)))
private theorem fact1649 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic39 _ _ _ fact660 («conditional_rule.closed-extension-scott» (X := (sp78)))
private theorem fact1650 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic2 _ _ fact661 («conditional_rule.closed-extension-b-space» (X := (sp78)))
private theorem fact1651 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic2 _ _ fact662 («conditional_rule.closed-extension-c-space» (X := (sp78)))
private theorem fact1652 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic0 _ _ fact663 («conditional_rule.closed-extension-core-compact» (X := (sp78)))
private theorem fact1653 : ¬(CompactSpace (sp50)) :=
  propLogic2 _ _ fact664 («conditional_rule.closed-extension-compact» (X := (sp78)))
private theorem fact1654 : LocallyCompactSpace (sp50) :=
  propLogic0 _ _ fact665 («conditional_rule.closed-extension-locally-compact» (X := (sp78)))
private theorem fact1655 : PrespectralSpace (sp50) :=
  propLogic0 _ _ fact666 («conditional_rule.closed-extension-compact-open-basis» (X := (sp78)))
private theorem fact1656 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic0 _ _ fact667 («conditional_rule.closed-extension-coherent» (X := (sp78)))
private theorem fact1657 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic2 _ _ fact668 («conditional_rule.closed-extension-noetherian» (X := (sp78)))
private theorem fact1658 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3598 : Nonempty (sp78) := condition729
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp78)))
private theorem fact1659 : ¬(Finite (sp50)) :=
  propLogic2 _ _ fact670 («conditional_rule.closed-extension-finite» (X := (sp78)))
private theorem fact1660 : Countable (sp50) :=
  propLogic0 _ _ fact671 («conditional_rule.closed-extension-countable» (X := (sp78)))
private theorem fact1661 : FirstCountableTopology (sp50) :=
  propLogic0 _ _ fact672 («conditional_rule.closed-extension-first-countable» (X := (sp78)))
private theorem fact1662 : SecondCountableTopology (sp50) :=
  propLogic0 _ _ fact673 («conditional_rule.closed-extension-second-countable» (X := (sp78)))
private theorem fact1663 : BaireSpace (sp50) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp78)))
private theorem fact1664 : T0Space (sp50) :=
  propLogic0 _ _ fact675 («conditional_rule.closed-extension-t0» (X := (sp78)))
private theorem fact1665 : TopologyByExample.DSpace (sp66) :=
  propLogic36 _ _ _ Shared03.fact927 Shared03.fact1612 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1666 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic36 _ _ _ Shared03.fact949 Shared02.fact756 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1667 : TopologyByExample.SoberSpace (sp66) :=
  propLogic36 _ _ _ Shared03.fact948 Shared02.fact753 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1668 : TopologyByExample.ScottTopologySpace (sp66) :=
  propLogic36 _ _ _ Shared03.fact1333 Shared03.fact1613 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1669 : BaireSpace (sp66) :=
  propLogic36 _ _ _ Shared02.fact761 Shared03.fact1628 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1670 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic27 _ _ fact703 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1671 : ¬(T1Space (sp4)) :=
  propLogic1 _ _ fact1670 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1672 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic27 _ _ fact709 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1673 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic5 _ _ fact1672 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp4)))
private theorem fact1674 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic8 _ («conditional_rule.closed-extension-path-connected» (X := (sp18)))
private theorem fact1675 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp18)) :=
  have _h3635 : Nonempty (sp45) := condition704
  propLogic31 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp45)))
private theorem fact1676 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic26 _ _ fact1675 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp18)))
private theorem fact1677 : ¬(T2Space (sp4)) :=
  propLogic24 _ _ _ fact1674 fact1676 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1678 : TopologyByExample.DSpace (sp4) :=
  propLogic29 _ _ fact708 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1679 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic27 _ _ fact710 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1680 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic26 _ _ fact711 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1681 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic136 _ _ _ fact712 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1682 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic27 _ _ fact713 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1683 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic27 _ _ fact714 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1684 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic29 _ _ fact715 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1685 : CompactSpace (sp4) :=
  propLogic29 _ _ fact716 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1686 : LocallyCompactSpace (sp4) :=
  propLogic29 _ _ fact717 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1687 : PrespectralSpace (sp4) :=
  propLogic29 _ _ fact718 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1688 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic29 _ _ fact719 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1689 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic27 _ _ fact720 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1690 : PreconnectedSpace (sp4) :=
  propLogic4 _ _ fact1674 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1691 : ¬(IndiscreteTopology (sp4)) :=
  propLogic5 _ _ fact1689 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp4)))
private theorem fact1692 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic9 _ _ _ fact1690 fact1691 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1693 : ¬(Finite (sp4)) :=
  propLogic27 _ _ fact722 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1694 : Countable (sp4) :=
  propLogic29 _ _ fact723 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1695 : FirstCountableTopology (sp4) :=
  propLogic29 _ _ fact724 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1696 : SecondCountableTopology (sp4) :=
  propLogic29 _ _ fact725 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1697 : BaireSpace (sp4) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1698 : T0Space (sp4) :=
  propLogic29 _ _ fact727 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1699 : TopologyByExample.TDSpace (sp24) :=
  propLogic29 _ _ fact728 («conditional_rule.closed-extension-t-d» (X := (sp54)))
private theorem fact1700 : TopologyByExample.PathPreconnectedSpace (sp24) :=
  propLogic8 _ («conditional_rule.closed-extension-path-connected» (X := (sp54)))
private theorem fact1701 : PreconnectedSpace (sp24) :=
  propLogic4 _ _ fact1700 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp24)))
private theorem fact1702 : TopologyByExample.HasIsolatedPoint (sp24) :=
  propLogic8 _ («conditional_rule.closed-extension-isolated-point» (X := (sp54)))
private theorem fact1703 : PreconnectedSpace (sp54) :=
  propLogic8 _ («conditional_rule.open-extension-connected» (X := (sp78)))
private theorem fact1704 : ¬(TotallyDisconnectedSpace (sp78)) :=
  propLogic35 _ _ _ Shared03.fact38 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1705 : ¬(TopologyByExample.HasDispersionPoint (sp54)) :=
  propLogic162 _ _ fact1704 («conditional_rule.open-extension-dispersion-point» (X := (sp78)))
private theorem fact1706 : ¬(CompletelyNormalSpace (sp78)) :=
  propLogic35 _ _ _ Shared01.fact369 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1707 : ¬(CompletelyNormalSpace (sp54)) :=
  propLogic2 _ _ fact1706 («conditional_rule.open-extension-completely-normal» (X := (sp78)))
private theorem fact1708 : ¬(TopologyByExample.BiconnectedSpace (sp54)) :=
  propLogic164 _ _ _ _ fact730 fact1705 fact1707 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp54)) (h1 := h1) (h3 := h3))
private theorem fact1709 : ¬(TopologyByExample.BiconnectedSpace (sp24)) :=
  propLogic165 _ _ _ fact1703 fact1708 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp54)))
private theorem fact1710 : ¬(Subsingleton (sp24)) :=
  propLogic1 _ _ fact1709 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp24)))
private theorem fact1711 : ¬(T1Space (sp24)) :=
  propLogic88 _ _ _ _ fact1701 fact1702 fact1710 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp24)))
private theorem fact1712 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic27 _ _ fact734 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1713 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic5 _ _ fact1712 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp24)))
private theorem fact1714 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp54)) :=
  have _h3714 : Nonempty (sp78) := condition729
  propLogic31 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp78)))
private theorem fact1715 : ¬(TopologyByExample.ArcConnectedSpace (sp24)) :=
  propLogic26 _ _ fact1714 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp54)))
private theorem fact1716 : ¬(T2Space (sp24)) :=
  propLogic24 _ _ _ fact1700 fact1715 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp24)))
private theorem fact1717 : TopologyByExample.DSpace (sp24) :=
  propLogic29 _ _ fact733 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1718 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic27 _ _ fact735 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1719 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic26 _ _ fact736 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1720 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic136 _ _ _ fact737 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1721 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic27 _ _ fact738 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1722 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic27 _ _ fact739 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1723 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic29 _ _ fact740 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1724 : CompactSpace (sp24) :=
  propLogic29 _ _ fact741 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1725 : LocallyCompactSpace (sp24) :=
  propLogic29 _ _ fact742 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1726 : PrespectralSpace (sp24) :=
  propLogic29 _ _ fact743 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1727 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic29 _ _ fact744 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1728 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic27 _ _ fact745 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1729 : ¬(IndiscreteTopology (sp24)) :=
  propLogic5 _ _ fact1728 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp24)))
private theorem fact1730 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic9 _ _ _ fact1701 fact1729 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp24)))
private theorem fact1731 : ¬(Finite (sp24)) :=
  propLogic27 _ _ fact747 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1732 : Countable (sp24) :=
  propLogic29 _ _ fact748 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1733 : FirstCountableTopology (sp24) :=
  propLogic29 _ _ fact749 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1734 : SecondCountableTopology (sp24) :=
  propLogic29 _ _ fact750 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1735 : BaireSpace (sp24) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1736 : T0Space (sp24) :=
  propLogic29 _ _ fact752 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1737 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic2 _ _ Shared01.fact1617 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1738 : Nonempty (sp66) := by
  have h3762 : Nonempty TopologyByExample.NatTopScottSpace := condition754
  let : Nonempty TopologyByExample.NatTopScottSpace := h3762
  have h3761 : Nonempty (sp66) := inferInstance
  exact h3761
private theorem fact1739 : ¬(T1Space (sp33)) :=
  have _h3763 : Nonempty (sp66) := condition1738
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact1740 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h3766 : Nonempty (sp66) := condition1738
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact1741 : ¬(T2Space (sp33)) :=
  have _h3769 : Nonempty (sp66) := condition1738
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact1742 : TopologyByExample.DSpace (sp33) :=
  propLogic0 _ _ fact1665 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact1743 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic0 _ _ fact1666 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact1744 : TopologyByExample.SoberSpace (sp33) :=
  propLogic0 _ _ fact1667 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact1745 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic2 _ _ Shared01.fact1592 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact1746 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic0 _ _ fact1668 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact1747 : TopologyByExample.BSpace (sp33) :=
  propLogic0 _ _ Shared01.fact1593 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact1748 : TopologyByExample.CSpace (sp33) :=
  propLogic0 _ _ Shared01.fact1594 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact1749 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic0 _ _ Shared01.fact1601 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact1750 : CompactSpace (sp33) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact1751 : LocallyCompactSpace (sp33) :=
  propLogic0 _ _ Shared01.fact1614 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact1752 : PrespectralSpace (sp33) :=
  propLogic0 _ _ Shared01.fact1600 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact1753 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic0 _ _ Shared01.fact1596 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact1754 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic2 _ _ Shared01.fact1615 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact1755 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h3798 : Nonempty (sp66) := condition1738
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1756 : ¬(Finite (sp33)) :=
  propLogic2 _ _ Shared01.fact1603 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact1757 : Countable (sp33) :=
  propLogic0 _ _ Shared01.fact1602 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact1758 : FirstCountableTopology (sp33) :=
  propLogic0 _ _ Shared01.fact1604 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact1759 : SecondCountableTopology (sp33) :=
  propLogic0 _ _ Shared01.fact1616 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact1760 : BaireSpace (sp33) :=
  propLogic0 _ _ fact1669 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact1761 : T0Space (sp33) :=
  propLogic0 _ _ Shared01.fact1618 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact1762 : TopologyByExample.TDSpace (sp72) :=
  propLogic0 _ _ Shared02.fact754 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1763 : ¬(T1Space (sp72)) :=
  have _h3815 : Nonempty TopologyByExample.KhalimskyLine := condition464
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1764 : ¬(TopologyByExample.KCSpace (sp72)) :=
  have _h3818 : Nonempty TopologyByExample.KhalimskyLine := condition464
  propLogic31 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1765 : ¬(T2Space (sp72)) :=
  have _h3821 : Nonempty TopologyByExample.KhalimskyLine := condition464
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1766 : TopologyByExample.DSpace (sp72) :=
  propLogic0 _ _ Shared03.fact1612 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1767 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic0 _ _ Shared02.fact756 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1768 : TopologyByExample.SoberSpace (sp72) :=
  propLogic0 _ _ Shared02.fact753 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1769 : AlexandrovDiscrete (sp72) :=
  propLogic0 _ _ Shared03.fact298 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1770 : TopologyByExample.ScottTopologySpace (sp72) :=
  propLogic0 _ _ Shared03.fact1613 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1771 : TopologyByExample.BSpace (sp72) :=
  propLogic0 _ _ Shared03.fact1585 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1772 : TopologyByExample.CSpace (sp72) :=
  propLogic0 _ _ Shared03.fact1586 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1773 : TopologyByExample.CoreCompactSpace (sp72) :=
  propLogic0 _ _ Shared03.fact300 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1774 : CompactSpace (sp72) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1775 : LocallyCompactSpace (sp72) :=
  propLogic0 _ _ Shared03.fact299 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1776 : PrespectralSpace (sp72) :=
  propLogic0 _ _ Shared03.fact1592 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1777 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic0 _ _ Shared03.fact1588 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1778 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic2 _ _ Shared03.fact337 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1779 : ¬(ZeroDimensionalSpace (sp72)) :=
  have _h3850 : Nonempty TopologyByExample.KhalimskyLine := condition464
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1780 : ¬(Finite (sp72)) :=
  propLogic2 _ _ Shared03.fact1597 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1781 : Countable (sp72) :=
  propLogic0 _ _ Shared03.fact310 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1782 : FirstCountableTopology (sp72) :=
  propLogic0 _ _ Shared03.fact1599 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1783 : SecondCountableTopology (sp72) :=
  propLogic0 _ _ Shared03.fact1616 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1784 : BaireSpace (sp72) :=
  propLogic0 _ _ Shared03.fact1628 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1785 : T0Space (sp72) :=
  propLogic0 _ _ Shared03.fact357 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1786 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic52 _ _ _ Shared03.fact719 Shared03.fact721 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem fact1787 : TopologyByExample.TDSpace (sp0) :=
  propLogic36 _ _ _ fact804 Shared01.fact593 («conditional_rule.sum-t-d» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1788 : ¬(T1Space (sp0)) :=
  propLogic38 _ _ _ fact807 («conditional_rule.sum-t1» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1789 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic38 _ _ _ fact808 («conditional_rule.sum-kc-space» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1790 : ¬(T2Space (sp0)) :=
  propLogic38 _ _ _ fact809 («conditional_rule.sum-t2» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1791 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic38 _ _ _ fact810 («conditional_rule.sum-d-space» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1792 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic38 _ _ _ fact811 («conditional_rule.sum-well-filtered» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1793 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic38 _ _ _ fact812 («conditional_rule.sum-sober» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1794 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic38 _ _ _ fact813 («conditional_rule.sum-alexandrov» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1795 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic38 _ _ _ fact814 («conditional_rule.sum-scott» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1796 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic38 _ _ _ fact815 («conditional_rule.sum-b-space» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1797 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic38 _ _ _ fact816 («conditional_rule.sum-c-space» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1798 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic36 _ _ _ fact817 Shared03.fact533 («conditional_rule.sum-core-compact» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1799 : ¬(CompactSpace (sp0)) :=
  propLogic38 _ _ _ fact818 («conditional_rule.sum-compact» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1800 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic35 _ _ _ Shared03.fact525 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1801 : ¬(PrespectralSpace (sp0)) :=
  propLogic38 _ _ _ fact820 («conditional_rule.sum-compact-open-basis» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1802 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic38 _ _ _ fact821 («conditional_rule.sum-coherent» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1803 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic38 _ _ _ fact822 («conditional_rule.sum-noetherian» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1804 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic38 _ _ _ fact823 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1805 : ¬(Finite (sp0)) :=
  propLogic38 _ _ _ fact824 («conditional_rule.sum-finite» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1806 : ¬(Countable (sp0)) :=
  propLogic38 _ _ _ fact825 («conditional_rule.sum-countable» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1807 : ¬(FirstCountableTopology (sp0)) :=
  propLogic38 _ _ _ fact826 («conditional_rule.sum-first-countable» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1808 : ¬(SecondCountableTopology (sp0)) :=
  propLogic38 _ _ _ fact827 («conditional_rule.sum-second-countable» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1809 : BaireSpace (sp0) :=
  propLogic36 _ _ _ fact828 Shared03.fact523 («conditional_rule.sum-baire» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1810 : T0Space (sp0) :=
  propLogic36 _ _ _ fact829 Shared03.fact557 («conditional_rule.sum-t0» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1811 : TopologyByExample.TDSpace (sp51) :=
  propLogic79 _ _ _ Shared03.fact1449 Shared03.fact697 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1812 : T1Space (sp51) :=
  propLogic79 _ _ _ Shared03.fact1439 Shared03.fact679 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1813 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic34 _ _ _ Shared03.fact1444 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1814 : ¬(T2Space (sp51)) :=
  propLogic34 _ _ _ Shared03.fact1454 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1815 : TopologyByExample.DSpace (sp51) :=
  propLogic79 _ _ _ Shared03.fact1440 Shared03.fact707 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1816 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic34 _ _ _ Shared03.fact1456 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1817 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic34 _ _ _ Shared03.fact1447 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1818 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic34 _ _ _ Shared00.fact5 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1819 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic34 _ _ _ Shared00.fact43 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1820 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic34 _ _ _ Shared00.fact11 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1821 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic34 _ _ _ Shared00.fact10 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1822 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic79 _ _ _ Shared00.fact31 Shared03.fact703 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1823 : ¬(CompactSpace (sp51)) :=
  propLogic41 _ _ _ Shared03.fact700 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1824 : LocallyCompactSpace (sp51) :=
  propLogic79 _ _ _ Shared00.fact40 Shared03.fact702 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1825 : ¬(PrespectralSpace (sp51)) :=
  propLogic41 _ _ _ Shared03.fact689 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1826 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic34 _ _ _ Shared03.fact1436 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1827 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic34 _ _ _ Shared00.fact41 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1828 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic34 _ _ _ Shared00.fact49 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1829 : ¬(Finite (sp51)) :=
  propLogic34 _ _ _ Shared00.fact36 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1830 : ¬(Countable (sp51)) :=
  propLogic41 _ _ _ Shared03.fact706 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1831 : FirstCountableTopology (sp51) :=
  propLogic79 _ _ _ Shared03.fact1442 Shared03.fact709 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1832 : ¬(SecondCountableTopology (sp51)) :=
  propLogic41 _ _ _ Shared03.fact712 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1833 : BaireSpace (sp51) :=
  propLogic79 _ _ _ Shared03.fact1433 Shared03.fact696 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1834 : T0Space (sp51) :=
  propLogic79 _ _ _ Shared03.fact1451 Shared03.fact713 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1835 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic34 _ _ _ Shared00.fact5 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1836 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic34 _ _ _ Shared00.fact43 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1837 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic34 _ _ _ Shared00.fact11 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1838 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic34 _ _ _ Shared00.fact10 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1839 : ¬(CompactSpace (sp49)) :=
  propLogic41 _ _ _ Shared03.fact726 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1840 : ¬(PrespectralSpace (sp49)) :=
  propLogic41 _ _ _ Shared03.fact727 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1841 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic34 _ _ _ Shared00.fact41 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1842 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic34 _ _ _ Shared00.fact49 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1843 : ¬(Finite (sp49)) :=
  propLogic34 _ _ _ Shared00.fact36 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1844 : Countable (sp49) :=
  propLogic79 _ _ _ Shared00.fact32 Shared03.fact730 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1845 : SecondCountableTopology (sp49) :=
  propLogic79 _ _ _ Shared00.fact44 Shared03.fact737 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1846 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic34 _ _ _ Shared00.fact5 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1847 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic34 _ _ _ Shared00.fact43 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1848 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic34 _ _ _ Shared00.fact11 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1849 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic34 _ _ _ Shared00.fact10 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1850 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic34 _ _ _ Shared00.fact41 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1851 : ¬(Finite (sp21)) :=
  propLogic34 _ _ _ Shared00.fact36 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1852 : PreirreducibleSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.hyperconnected
private theorem fact1853 : ¬(Subsingleton TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic1 _ _ Shared00.fact647 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1854 : ¬(T1Space TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic88 _ _ _ _ fact1852 Shared00.fact643 fact1853 (fun _ _ _ ↦ «conditional_rule.hyperconnected-t1-sober-implies-subsingleton» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1855 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic1 _ _ fact1854 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1856 : ¬(TopologyByExample.KCSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic5 _ _ fact1855 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1857 : ¬(T2Space TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic9 _ _ _ fact1852 fact1853 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1858 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
  propLogic13 _ _ fact1852 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1859 : ¬(IndiscreteTopology TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic1 _ _ Shared00.fact640 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1860 : ¬(CompletelyRegularSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic22 _ _ _ fact1858 fact1859 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1861 : ¬(ZeroDimensionalSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic1 _ _ fact1860 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1862 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic35 _ _ _ Shared01.fact522 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1863 : ¬(T1Space (sp28)) :=
  propLogic35 _ _ _ Shared01.fact516 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1864 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic35 _ _ _ Shared01.fact518 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1865 : ¬(T2Space (sp28)) :=
  propLogic35 _ _ _ Shared01.fact523 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1866 : TopologyByExample.DSpace (sp28) :=
  propLogic36 _ _ _ Shared00.fact646 Shared01.fact511 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1867 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic36 _ _ _ Shared00.fact645 Shared01.fact497 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1868 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic35 _ _ _ Shared01.fact498 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1869 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic35 _ _ _ Shared01.fact500 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1870 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic36 _ _ _ Shared00.fact648 Shared01.fact520 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1871 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic35 _ _ _ Shared01.fact503 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1872 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic35 _ _ _ Shared01.fact502 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1873 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic35 _ _ _ Shared01.fact508 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1874 : ¬(CompactSpace (sp28)) :=
  propLogic38 _ _ _ Shared00.fact640 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1875 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic35 _ _ _ Shared01.fact501 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1876 : ¬(PrespectralSpace (sp28)) :=
  propLogic35 _ _ _ Shared01.fact507 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1877 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic36 _ _ _ Shared00.fact639 Shared01.fact505 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1878 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic35 _ _ _ Shared01.fact519 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1879 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic35 _ _ _ Shared01.fact525 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1880 : ¬(Finite (sp28)) :=
  propLogic35 _ _ _ Shared01.fact512 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1881 : Countable (sp28) :=
  propLogic36 _ _ _ Shared00.fact642 Shared01.fact509 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1882 : ¬(FirstCountableTopology (sp28)) :=
  propLogic35 _ _ _ Shared01.fact499 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1883 : ¬(SecondCountableTopology (sp28)) :=
  propLogic35 _ _ _ Shared01.fact521 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1884 : BaireSpace (sp28) :=
  propLogic36 _ _ _ Shared00.fact638 Shared01.fact504 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1885 : T0Space (sp28) :=
  propLogic36 _ _ _ Shared00.fact644 Shared01.fact496 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1886 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic34 _ _ _ Shared00.fact652 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1887 : ¬(T1Space (sp39)) :=
  propLogic34 _ _ _ fact1854 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1888 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic34 _ _ _ fact1856 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1889 : ¬(T2Space (sp39)) :=
  propLogic34 _ _ _ fact1857 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1890 : TopologyByExample.DSpace (sp39) :=
  propLogic79 _ _ _ Shared00.fact646 Shared03.fact1322 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1891 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic79 _ _ _ Shared00.fact645 Shared03.fact1345 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1892 : TopologyByExample.SoberSpace (sp39) :=
  propLogic79 _ _ _ Shared00.fact643 Shared03.fact1338 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1893 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic34 _ _ _ Shared00.fact635 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1894 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic79 _ _ _ Shared00.fact648 Shared03.fact1332 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1895 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic34 _ _ _ Shared00.fact637 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1896 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic34 _ _ _ Shared00.fact636 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1897 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic34 _ _ _ Shared00.fact633 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1898 : ¬(CompactSpace (sp39)) :=
  propLogic34 _ _ _ Shared00.fact640 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1899 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic34 _ _ _ Shared00.fact634 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1900 : ¬(PrespectralSpace (sp39)) :=
  propLogic34 _ _ _ Shared00.fact641 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1901 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic41 _ _ _ Shared03.fact1311 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1902 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic34 _ _ _ Shared00.fact650 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1903 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic34 _ _ _ fact1861 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1904 : ¬(Finite (sp39)) :=
  propLogic34 _ _ _ Shared00.fact647 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1905 : Countable (sp39) :=
  propLogic79 _ _ _ Shared00.fact642 Shared03.fact1320 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1906 : ¬(FirstCountableTopology (sp39)) :=
  propLogic34 _ _ _ Shared00.fact649 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1907 : ¬(SecondCountableTopology (sp39)) :=
  propLogic34 _ _ _ Shared00.fact651 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1908 : BaireSpace (sp39) :=
  propLogic79 _ _ _ Shared00.fact638 Shared03.fact1307 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1909 : T0Space (sp39) :=
  propLogic79 _ _ _ Shared00.fact644 Shared03.fact1337 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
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
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared01.fact1522, Shared01.fact1526, fact27, fact29, Shared01.fact1518, fact30, fact31, fact34, fact36, fact47, fact49, Shared01.fact1517, fact50, fact54, fact55, fact56, fact61, fact62, fact65, fact70, fact75, fact78, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true Shared01.fact1522) (dec_false Shared01.fact1526) (dec_false fact27) (dec_false fact29) (dec_false Shared01.fact1518) (dec_false fact30) (dec_false fact31) (dec_false fact34) (dec_false fact36) (dec_false fact47) (dec_false fact49) (dec_true Shared01.fact1517) (dec_false fact50) (dec_true fact54) (dec_false fact55) (dec_false fact56) (dec_false fact61) (dec_false fact62) (dec_false fact65) (dec_false fact70) (dec_false fact75) (dec_false fact78) (dec_false fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared01.fact1525, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared03.fact444, Shared00.fact1840, fact83, fact85, Shared03.fact419, Shared03.fact453, Shared03.fact441, Shared03.fact373, Shared03.fact435, Shared03.fact376, Shared03.fact380, Shared03.fact403, Shared03.fact390, fact87, Shared03.fact394, Shared03.fact384, Shared03.fact432, fact89, Shared03.fact422, Shared03.fact410, Shared03.fact425, Shared03.fact438, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false Shared03.fact444) (dec_false Shared00.fact1840) (dec_false fact83) (dec_false fact85) (dec_true Shared03.fact419) (dec_false Shared03.fact453) (dec_false Shared03.fact441) (dec_false Shared03.fact373) (dec_false Shared03.fact435) (dec_false Shared03.fact376) (dec_false Shared03.fact380) (dec_true Shared03.fact403) (dec_false Shared03.fact390) (dec_true fact87) (dec_false Shared03.fact394) (dec_false Shared03.fact384) (dec_false Shared03.fact432) (dec_false fact89) (dec_false Shared03.fact422) (dec_false Shared03.fact410) (dec_false Shared03.fact425) (dec_false Shared03.fact438) (dec_false fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared03.fact448, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact92, fact93, fact82, fact84, Shared03.fact418, Shared03.fact452, Shared03.fact440, Shared03.fact372, Shared03.fact434, Shared03.fact375, Shared03.fact379, Shared03.fact402, Shared03.fact389, fact86, Shared03.fact393, Shared03.fact383, Shared03.fact431, fact88, Shared03.fact421, Shared03.fact409, Shared03.fact424, Shared03.fact437, fact90⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact92) (dec_true fact93) (dec_false fact82) (dec_false fact84) (dec_true Shared03.fact418) (dec_false Shared03.fact452) (dec_false Shared03.fact440) (dec_false Shared03.fact372) (dec_false Shared03.fact434) (dec_false Shared03.fact375) (dec_false Shared03.fact379) (dec_true Shared03.fact402) (dec_false Shared03.fact389) (dec_true fact86) (dec_false Shared03.fact393) (dec_false Shared03.fact383) (dec_false Shared03.fact431) (dec_false fact88) (dec_false Shared03.fact421) (dec_false Shared03.fact409) (dec_false Shared03.fact424) (dec_false Shared03.fact437) (dec_false fact90)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact447, realises31⟩
-- 11111110000000010001000: sum(arens-space, kirch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) := ⟨fact97, fact98, fact100, fact101, fact103, fact105, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact117, fact118, fact123, fact124, fact126, fact127, fact128, fact133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)) = (fun i ↦ (557183 : Nat).testBit i.val) :=
  Core.mk_realises 557183 (dec_true fact97) (dec_true fact98) (dec_true fact100) (dec_true fact101) (dec_true fact103) (dec_true fact105) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_true fact117) (dec_false fact118) (dec_false fact123) (dec_false fact124) (dec_true fact126) (dec_false fact127) (dec_false fact128) (dec_false fact133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557183 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)), inferInstance, fact135, realises179⟩
-- 00000000000101000000100: sum(long-ray, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness227 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises227 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058816 : Nat).testBit i.val) :=
  Core.mk_realises 1058816 (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_true fact147) (dec_false fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_false fact157) (dec_false fact158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow227 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact159, realises227⟩
-- 10000000000101000000100: sum(long-ray, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness228 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared01.fact1547, Shared01.fact1550, fact160, fact161, Shared01.fact1538, fact162, fact163, fact164, fact165, fact166, fact167, Shared01.fact1533, fact168, fact169, fact170, fact171, fact172, fact173, fact174, Shared01.fact1537, Shared01.fact1540, Shared01.fact1542, fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises228 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1058817 : Nat).testBit i.val) :=
  Core.mk_realises 1058817 (dec_true Shared01.fact1547) (dec_false Shared01.fact1550) (dec_false fact160) (dec_false fact161) (dec_false Shared01.fact1538) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_true Shared01.fact1533) (dec_false fact168) (dec_true fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false Shared01.fact1537) (dec_true Shared01.fact1540) (dec_false Shared01.fact1542) (dec_false fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow228 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058817 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared01.fact1549, realises228⟩
-- 10001000000101000000100: sum(long-ray, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  Core.mk_realises 1058833 (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_false fact188) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_true fact196) (dec_false fact197) (dec_false fact198)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact199, realises230⟩
-- 11001000000101000000100: sum(long-ray, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  Core.mk_realises 1058835 (dec_true fact200) (dec_true fact201) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact220) (dec_false fact221) (dec_false fact222)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact223, realises231⟩
-- 00000000000111000000100: open-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness235 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact224, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises235 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false fact224) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_true fact237) (dec_true fact238) (dec_true fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_false fact247) (dec_false fact248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow235 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact249, realises235⟩
-- 00000000000101010000100: sum(long-ray, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness279 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises279 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  Core.mk_realises 1091584 (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_true fact263) (dec_false fact264) (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_false fact271) (dec_false fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow279 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact273, realises279⟩
-- 00001000000101010000100: sum(long-ray, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises281 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  Core.mk_realises 1091600 (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact285) (dec_false fact286) (dec_true fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact297, realises281⟩
-- 10001000000101010000100: sum(long-ray, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness282 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises282 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  Core.mk_realises 1091601 (dec_true fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_true fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact321, realises282⟩
-- 11001000000101010000100: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness283 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises283 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  Core.mk_realises 1091603 (dec_true fact322) (dec_true fact323) (dec_false fact324) (dec_false fact325) (dec_true fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_true fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, fact345, realises283⟩
-- 00000000000111010000100: open-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness287 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact346, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises287 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  Core.mk_realises 1095680 (dec_false fact346) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_true fact359) (dec_true fact360) (dec_false fact361) (dec_true fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_false fact368) (dec_false fact369)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact370, realises287⟩
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact371, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact371) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_true fact384) (dec_true fact385) (dec_false fact386) (dec_true fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_true fact392) (dec_false fact393) (dec_false fact394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact395, realises290⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact259, Shared01.fact1200, fact26, fact28, Shared02.fact231, Shared02.fact266, Shared02.fact256, Shared02.fact197, Shared02.fact246, Shared02.fact199, Shared02.fact205, Shared02.fact222, Shared02.fact213, fact53, Shared02.fact215, Shared02.fact208, Shared02.fact243, fact396, Shared02.fact235, Shared02.fact228, Shared02.fact239, Shared02.fact251, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true Shared02.fact259) (dec_false Shared01.fact1200) (dec_false fact26) (dec_false fact28) (dec_false Shared02.fact231) (dec_false Shared02.fact266) (dec_false Shared02.fact256) (dec_false Shared02.fact197) (dec_false Shared02.fact246) (dec_false Shared02.fact199) (dec_false Shared02.fact205) (dec_true Shared02.fact222) (dec_false Shared02.fact213) (dec_true fact53) (dec_false Shared02.fact215) (dec_false Shared02.fact208) (dec_false Shared02.fact243) (dec_false fact396) (dec_false Shared02.fact235) (dec_false Shared02.fact228) (dec_true Shared02.fact239) (dec_true Shared02.fact251) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact262, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared03.fact1661, Shared03.fact1663, fact397, fact398, Shared03.fact1654, Shared03.fact1664, Shared03.fact1660, Shared03.fact1646, Shared03.fact1658, Shared03.fact1647, Shared03.fact1648, Shared03.fact1652, Shared03.fact1650, fact399, Shared03.fact1651, Shared03.fact1649, Shared03.fact1657, fact400, Shared03.fact1655, Shared03.fact1653, Shared03.fact1656, Shared03.fact1659, fact401⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false Shared03.fact1661) (dec_false Shared03.fact1663) (dec_false fact397) (dec_false fact398) (dec_true Shared03.fact1654) (dec_false Shared03.fact1664) (dec_false Shared03.fact1660) (dec_false Shared03.fact1646) (dec_false Shared03.fact1658) (dec_false Shared03.fact1647) (dec_false Shared03.fact1648) (dec_true Shared03.fact1652) (dec_false Shared03.fact1650) (dec_true fact399) (dec_false Shared03.fact1651) (dec_false Shared03.fact1649) (dec_false Shared03.fact1657) (dec_false fact400) (dec_false Shared03.fact1655) (dec_false Shared03.fact1653) (dec_true Shared03.fact1656) (dec_true Shared03.fact1659) (dec_false fact401)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared03.fact1662, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact402, fact403, fact404, fact405, fact407, fact409, fact411, fact412, fact414, fact416, fact418, fact420, fact422, fact424, fact426, fact428, fact430, fact431, fact432, fact434, fact436, fact438, fact440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact407) (dec_false fact409) (dec_false fact411) (dec_false fact412) (dec_false fact414) (dec_false fact416) (dec_false fact418) (dec_true fact420) (dec_false fact422) (dec_true fact424) (dec_true fact426) (dec_false fact428) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact434) (dec_true fact436) (dec_true fact438) (dec_false fact440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact442, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact443, fact444, fact445, fact446, fact406, fact408, fact410, fact447, fact413, fact415, fact417, fact419, fact421, fact423, fact425, fact427, fact429, fact448, fact449, fact433, fact435, fact437, fact439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact406) (dec_false fact408) (dec_false fact410) (dec_false fact447) (dec_false fact413) (dec_false fact415) (dec_false fact417) (dec_true fact419) (dec_false fact421) (dec_true fact423) (dec_true fact425) (dec_false fact427) (dec_false fact429) (dec_false fact448) (dec_false fact449) (dec_false fact433) (dec_true fact435) (dec_true fact437) (dec_false fact439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact441, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact450, fact451, fact452, fact453, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact463, fact467, fact469, fact471, fact473, fact475, fact476, fact477, fact479, fact481, fact483, fact484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_true fact463) (dec_false fact467) (dec_true fact469) (dec_true fact471) (dec_false fact473) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact479) (dec_true fact481) (dec_true fact483) (dec_false fact484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact486, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_true fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_true fact498) (dec_false fact499) (dec_true fact500) (dec_true fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_true fact507) (dec_true fact508) (dec_false fact509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact510, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_true fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_true fact531) (dec_true fact532) (dec_false fact533)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact534, realises372⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact535, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact535) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_true fact549) (dec_false fact550) (dec_false fact551) (dec_true fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_true fact557) (dec_true fact558) (dec_false fact559)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact560, realises381⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact96, fact95, fact99, fact94, fact102, fact104, fact106, fact565, fact569, fact571, fact570, fact572, fact574, fact568, fact575, fact116, fact578, fact122, fact577, fact125, fact566, fact579, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact96) (dec_true fact95) (dec_true fact99) (dec_true fact94) (dec_true fact102) (dec_true fact104) (dec_true fact106) (dec_false fact565) (dec_false fact569) (dec_false fact571) (dec_false fact570) (dec_false fact572) (dec_false fact574) (dec_false fact568) (dec_false fact575) (dec_true fact116) (dec_false fact578) (dec_false fact122) (dec_false fact577) (dec_true fact125) (dec_true fact566) (dec_true fact579) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact134, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact580, fact581, fact582, fact583, fact585, fact587, fact589, fact590, fact592, fact594, fact596, fact598, fact600, fact602, fact604, fact606, fact608, fact609, fact610, fact612, fact614, fact616, fact618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact585) (dec_false fact587) (dec_false fact589) (dec_false fact590) (dec_false fact592) (dec_false fact594) (dec_false fact596) (dec_true fact598) (dec_false fact600) (dec_true fact602) (dec_true fact604) (dec_true fact606) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_true fact612) (dec_true fact614) (dec_true fact616) (dec_false fact618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact620, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact621, fact622, fact623, fact624, fact584, fact586, fact588, fact625, fact591, fact593, fact595, fact597, fact599, fact601, fact603, fact605, fact607, fact626, fact627, fact611, fact613, fact615, fact617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact584) (dec_false fact586) (dec_false fact588) (dec_false fact625) (dec_false fact591) (dec_false fact593) (dec_false fact595) (dec_true fact597) (dec_false fact599) (dec_true fact601) (dec_true fact603) (dec_true fact605) (dec_false fact607) (dec_false fact626) (dec_false fact627) (dec_true fact611) (dec_true fact613) (dec_true fact615) (dec_false fact617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact619, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_true fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_true fact639) (dec_false fact640) (dec_true fact641) (dec_true fact642) (dec_true fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_true fact647) (dec_true fact648) (dec_true fact649) (dec_false fact650)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact651, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_true fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_true fact663) (dec_false fact664) (dec_true fact665) (dec_true fact666) (dec_true fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_true fact671) (dec_true fact672) (dec_true fact673) (dec_false fact674)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact675, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_true fact684) (dec_true fact686) (dec_true fact687) (dec_true fact688) (dec_false fact689) (dec_true fact690) (dec_true fact691) (dec_true fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_true fact696) (dec_true fact697) (dec_true fact698) (dec_false fact699)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact700, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact701, Shared03.fact1620, Shared03.fact1609, Shared03.fact1622, Shared03.fact1596, Shared03.fact1623, Shared03.fact1618, fact702, Shared03.fact1615, fact685, Shared03.fact1587, Shared03.fact1594, Shared03.fact1591, Shared03.fact1610, Shared03.fact1593, Shared03.fact1590, Shared03.fact1611, Shared03.fact1627, Shared03.fact1598, Shared03.fact1595, Shared03.fact1600, Shared03.fact1617, Shared03.fact1584⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact701) (dec_false Shared03.fact1620) (dec_false Shared03.fact1609) (dec_false Shared03.fact1622) (dec_false Shared03.fact1596) (dec_false Shared03.fact1623) (dec_false Shared03.fact1618) (dec_true fact702) (dec_true Shared03.fact1615) (dec_true fact685) (dec_true Shared03.fact1587) (dec_true Shared03.fact1594) (dec_false Shared03.fact1591) (dec_true Shared03.fact1610) (dec_true Shared03.fact1593) (dec_true Shared03.fact1590) (dec_false Shared03.fact1611) (dec_false Shared03.fact1627) (dec_false Shared03.fact1598) (dec_true Shared03.fact1595) (dec_true Shared03.fact1600) (dec_true Shared03.fact1617) (dec_false Shared03.fact1584)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact1619, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact703, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact703) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_true fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_true fact715) (dec_true fact716) (dec_true fact717) (dec_true fact718) (dec_true fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_true fact723) (dec_true fact724) (dec_true fact725) (dec_false fact726)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact727, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact728, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact728) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_true fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_true fact740) (dec_true fact741) (dec_true fact742) (dec_true fact743) (dec_true fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_true fact748) (dec_true fact749) (dec_true fact750) (dec_false fact751)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact752, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact753, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact753) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_true fact766) (dec_true fact767) (dec_true fact768) (dec_true fact769) (dec_true fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_true fact774) (dec_true fact775) (dec_true fact776) (dec_false fact777)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact778, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact779, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact779) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_true fact787) (dec_true fact788) (dec_true fact789) (dec_true fact790) (dec_true fact791) (dec_true fact792) (dec_true fact793) (dec_true fact794) (dec_true fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_true fact799) (dec_true fact800) (dec_true fact801) (dec_false fact802)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact803, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact804, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact804) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_true fact817) (dec_false fact818) (dec_true fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact829, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared03.fact445, Shared03.fact450, Shared03.fact429, Shared03.fact451, Shared03.fact420, Shared03.fact454, Shared03.fact442, Shared03.fact374, Shared03.fact436, Shared03.fact377, Shared03.fact381, Shared03.fact404, Shared03.fact391, fact830, Shared03.fact395, Shared03.fact385, Shared03.fact433, Shared03.fact455, Shared03.fact423, Shared03.fact411, Shared03.fact426, Shared03.fact439, Shared03.fact378⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false Shared03.fact445) (dec_false Shared03.fact450) (dec_false Shared03.fact429) (dec_false Shared03.fact451) (dec_true Shared03.fact420) (dec_false Shared03.fact454) (dec_false Shared03.fact442) (dec_false Shared03.fact374) (dec_false Shared03.fact436) (dec_false Shared03.fact377) (dec_false Shared03.fact381) (dec_true Shared03.fact404) (dec_false Shared03.fact391) (dec_true fact830) (dec_false Shared03.fact395) (dec_false Shared03.fact385) (dec_false Shared03.fact433) (dec_false Shared03.fact455) (dec_false Shared03.fact423) (dec_false Shared03.fact411) (dec_false Shared03.fact426) (dec_false Shared03.fact439) (dec_true Shared03.fact378)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, Shared03.fact449, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_true fact836) (dec_true fact837) (dec_true fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_true fact843) (dec_false fact844) (dec_true fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_true fact854)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact855, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact856, fact858, fact859, fact860, fact862, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact884⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact856) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_true fact862) (dec_true fact864) (dec_true fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_true fact870) (dec_true fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact884)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact885, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_true fact890) (dec_true fact891) (dec_true fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_true fact897) (dec_true fact898) (dec_true fact899) (dec_false fact900) (dec_true fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_true fact909)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact910, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨Shared03.fact674, Shared03.fact673, fact38, fact911, fact861, fact863, fact51, fact33, fact35, fact46, fact48, Shared03.fact671, fact871, fact52, fact45, fact901, fact60, fact44, fact64, fact69, fact74, fact77, fact883⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true Shared03.fact674) (dec_true Shared03.fact673) (dec_true fact38) (dec_true fact911) (dec_true fact861) (dec_true fact863) (dec_true fact51) (dec_false fact33) (dec_false fact35) (dec_false fact46) (dec_false fact48) (dec_true Shared03.fact671) (dec_true fact871) (dec_true fact52) (dec_false fact45) (dec_true fact901) (dec_false fact60) (dec_false fact44) (dec_false fact64) (dec_false fact69) (dec_false fact74) (dec_false fact77) (dec_true fact883)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, Shared03.fact676, realises629⟩
-- 00000000000101000000101: closed-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness756 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises756 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  Core.mk_realises 5253120 (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_true fact923) (dec_false fact924) (dec_true fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_true fact932) (dec_false fact933) (dec_true fact934)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow756 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact935, realises756⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact936, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact936) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_true fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_true fact948) (dec_false fact949) (dec_true fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact957) (dec_false fact958) (dec_true fact959)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact960, realises759⟩
-- 00001110000101000000101: sum(long-ray, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness760 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact961, fact962, fact963, fact964, fact965, fact967, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises760 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5253232 : Nat).testBit i.val) :=
  Core.mk_realises 5253232 (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_true fact965) (dec_true fact967) (dec_true fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_true fact974) (dec_false fact975) (dec_true fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_true fact983) (dec_false fact984) (dec_true fact985)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow760 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253232 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact986, realises760⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_true fact991) (dec_true fact992) (dec_true fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_false fact999) (dec_true fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_true fact1007) (dec_false fact1008) (dec_true fact1009)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1010, realises761⟩
-- 00000000000111000000101: closed-extension(open-extension(sum(long-ray, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness768 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1011, fact1013, fact1015, fact1019, fact1012, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1014, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises768 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  Core.mk_realises 5257216 (dec_false fact1011) (dec_false fact1013) (dec_false fact1015) (dec_false fact1019) (dec_false fact1012) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026) (dec_true fact1027) (dec_true fact1028) (dec_false fact1029) (dec_false fact1014) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_true fact1034) (dec_false fact1035) (dec_true fact1036)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow768 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1037, realises768⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_true fact1049) (dec_false fact1050) (dec_true fact1051) (dec_false fact1052) (dec_true fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_true fact1058) (dec_false fact1059) (dec_true fact1060)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1061, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1062, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact1062) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_true fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_true fact1074) (dec_false fact1075) (dec_true fact1076) (dec_false fact1077) (dec_true fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_true fact1083) (dec_false fact1084) (dec_true fact1085)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1086, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_true fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_true fact1098) (dec_false fact1099) (dec_true fact1100) (dec_false fact1101) (dec_true fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_true fact1107) (dec_false fact1108) (dec_true fact1109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1110, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_true fact1115) (dec_true fact1116) (dec_true fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_false fact1123) (dec_true fact1124) (dec_false fact1125) (dec_true fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131) (dec_false fact1132) (dec_true fact1133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1134, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_true fact1139) (dec_true fact1140) (dec_true fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_true fact1146) (dec_false fact1147) (dec_true fact1148) (dec_false fact1149) (dec_true fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_true fact1155) (dec_false fact1156) (dec_true fact1157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1158, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared03.fact697, Shared03.fact679, Shared03.fact684, Shared03.fact678, Shared03.fact707, fact966, fact968, Shared03.fact683, Shared03.fact711, Shared03.fact690, Shared03.fact698, Shared03.fact703, Shared03.fact700, Shared03.fact702, Shared03.fact689, Shared03.fact699, Shared03.fact710, Shared03.fact688, Shared03.fact708, Shared03.fact706, Shared03.fact709, Shared03.fact712, Shared03.fact696⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared03.fact697) (dec_true Shared03.fact679) (dec_true Shared03.fact684) (dec_true Shared03.fact678) (dec_true Shared03.fact707) (dec_true fact966) (dec_true fact968) (dec_false Shared03.fact683) (dec_false Shared03.fact711) (dec_false Shared03.fact690) (dec_false Shared03.fact698) (dec_true Shared03.fact703) (dec_false Shared03.fact700) (dec_true Shared03.fact702) (dec_false Shared03.fact689) (dec_true Shared03.fact699) (dec_false Shared03.fact710) (dec_false Shared03.fact688) (dec_false Shared03.fact708) (dec_false Shared03.fact706) (dec_true Shared03.fact709) (dec_false Shared03.fact712) (dec_true Shared03.fact696)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared03.fact713, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_true fact1163) (dec_true fact1164) (dec_true fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_true fact1170) (dec_true fact1171) (dec_true fact1172) (dec_false fact1173) (dec_true fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_true fact1179) (dec_false fact1180) (dec_true fact1181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1182, realises842⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_true fact1203) (dec_true fact1204) (dec_true fact1205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1206, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211) (dec_true fact1212) (dec_true fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_true fact1227) (dec_true fact1228) (dec_true fact1229)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1230, realises892⟩
-- 11001110000000000000111: product(metric-fan, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness894 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1231, fact1232, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises894 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  Core.mk_realises 7340147 (dec_true fact1231) (dec_true fact1232) (dec_false fact1234) (dec_false fact1235) (dec_true fact1236) (dec_true fact1237) (dec_true fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_true fact1252) (dec_true fact1253) (dec_true fact1254)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow894 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1255, realises894⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1256, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1256) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_true fact1278) (dec_true fact1279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1280, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1281, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1281) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_true fact1287) (dec_true fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_true fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_true fact1302) (dec_true fact1303) (dec_true fact1304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1305, realises900⟩
-- 10001110000010000000111: open-extension(product(metric-fan, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness901 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1306, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises901 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7344241 : Nat).testBit i.val) :=
  Core.mk_realises 7344241 (dec_true fact1306) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_true fact1311) (dec_true fact1312) (dec_true fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_true fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_true fact1327) (dec_true fact1328) (dec_true fact1329)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow901 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344241 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1330, realises901⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact260, Shared02.fact264, Shared02.fact242, Shared02.fact265, Shared02.fact232, Shared02.fact267, Shared02.fact257, Shared02.fact198, Shared02.fact247, Shared02.fact200, Shared02.fact206, Shared02.fact223, Shared02.fact214, fact1331, Shared02.fact216, Shared02.fact209, Shared02.fact244, Shared02.fact268, Shared02.fact236, Shared02.fact229, Shared02.fact240, Shared02.fact252, Shared02.fact201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true Shared02.fact260) (dec_false Shared02.fact264) (dec_false Shared02.fact242) (dec_false Shared02.fact265) (dec_false Shared02.fact232) (dec_false Shared02.fact267) (dec_false Shared02.fact257) (dec_false Shared02.fact198) (dec_false Shared02.fact247) (dec_false Shared02.fact200) (dec_false Shared02.fact206) (dec_true Shared02.fact223) (dec_false Shared02.fact214) (dec_true fact1331) (dec_false Shared02.fact216) (dec_false Shared02.fact209) (dec_false Shared02.fact244) (dec_false Shared02.fact268) (dec_false Shared02.fact236) (dec_false Shared02.fact229) (dec_true Shared02.fact240) (dec_true Shared02.fact252) (dec_true Shared02.fact201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared02.fact263, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared01.fact170, Shared01.fact177, Shared01.fact150, Shared01.fact178, Shared01.fact134, Shared01.fact181, Shared01.fact166, Shared01.fact90, Shared01.fact155, Shared01.fact92, Shared01.fact98, Shared01.fact121, Shared01.fact106, fact1332, Shared01.fact108, Shared01.fact101, Shared01.fact152, Shared01.fact182, Shared01.fact138, Shared01.fact127, Shared01.fact147, Shared01.fact159, Shared01.fact93⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false Shared01.fact170) (dec_false Shared01.fact177) (dec_false Shared01.fact150) (dec_false Shared01.fact178) (dec_true Shared01.fact134) (dec_false Shared01.fact181) (dec_false Shared01.fact166) (dec_false Shared01.fact90) (dec_false Shared01.fact155) (dec_false Shared01.fact92) (dec_false Shared01.fact98) (dec_true Shared01.fact121) (dec_false Shared01.fact106) (dec_true fact1332) (dec_false Shared01.fact108) (dec_false Shared01.fact101) (dec_false Shared01.fact152) (dec_false Shared01.fact182) (dec_false Shared01.fact138) (dec_false Shared01.fact127) (dec_true Shared01.fact147) (dec_true Shared01.fact159) (dec_true Shared01.fact93)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, Shared01.fact176, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_true fact1337) (dec_true fact1338) (dec_true fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_true fact1344) (dec_false fact1345) (dec_true fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_true fact1353) (dec_true fact1354) (dec_true fact1355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1356, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_true fact1361) (dec_true fact1362) (dec_true fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_false fact1369) (dec_true fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_true fact1377) (dec_true fact1378) (dec_true fact1379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1380, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared03.fact651, Shared03.fact416, Shared03.fact655, Shared03.fact659, Shared03.fact417, Shared03.fact660, Shared03.fact658, Shared03.fact648, Shared03.fact656, Shared03.fact647, Shared03.fact652, Shared03.fact401, Shared03.fact388, Shared03.fact400, Shared03.fact392, Shared03.fact382, Shared03.fact430, Shared03.fact661, Shared03.fact653, Shared03.fact408, Shared03.fact654, Shared03.fact657, Shared03.fact650⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared03.fact651) (dec_true Shared03.fact416) (dec_false Shared03.fact655) (dec_false Shared03.fact659) (dec_true Shared03.fact417) (dec_true Shared03.fact660) (dec_true Shared03.fact658) (dec_false Shared03.fact648) (dec_false Shared03.fact656) (dec_false Shared03.fact647) (dec_false Shared03.fact652) (dec_true Shared03.fact401) (dec_false Shared03.fact388) (dec_true Shared03.fact400) (dec_false Shared03.fact392) (dec_false Shared03.fact382) (dec_false Shared03.fact430) (dec_false Shared03.fact661) (dec_false Shared03.fact653) (dec_false Shared03.fact408) (dec_true Shared03.fact654) (dec_true Shared03.fact657) (dec_true Shared03.fact650)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared03.fact446, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1381, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1381) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_true fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_true fact1395) (dec_false fact1396) (dec_true fact1397) (dec_true fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_true fact1404) (dec_true fact1405) (dec_true fact1406)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1407, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1408, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1408) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_true fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_true fact1420) (dec_false fact1421) (dec_true fact1422) (dec_true fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_true fact1429) (dec_true fact1430) (dec_true fact1431)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1432, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1433, fact1434, fact1435, fact1436, fact1437, fact1439, fact1441, fact1442, fact1444, fact1446, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1461⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_true fact1439) (dec_true fact1441) (dec_false fact1442) (dec_false fact1444) (dec_false fact1446) (dec_false fact1448) (dec_true fact1449) (dec_false fact1450) (dec_true fact1451) (dec_true fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_true fact1458) (dec_true fact1459) (dec_true fact1461)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1462, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1463, fact1464, fact1465, fact1466, fact454, fact1438, fact1440, fact1467, fact1443, fact1445, fact1447, fact462, fact466, fact468, fact470, fact472, fact474, fact1468, fact1469, fact478, fact480, fact482, fact1460⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_true fact454) (dec_true fact1438) (dec_true fact1440) (dec_false fact1467) (dec_false fact1443) (dec_false fact1445) (dec_false fact1447) (dec_true fact462) (dec_false fact466) (dec_true fact468) (dec_true fact470) (dec_false fact472) (dec_false fact474) (dec_false fact1468) (dec_false fact1469) (dec_false fact478) (dec_true fact480) (dec_true fact482) (dec_true fact1460)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact485, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_true fact1490) (dec_true fact1491) (dec_true fact1492)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1493, realises952⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1494, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1494) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_true fact1507) (dec_false fact1508) (dec_false fact1509) (dec_true fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_true fact1515) (dec_true fact1516) (dec_true fact1517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1518, realises960⟩
-- 10000000000000000001111: sum(metric-fan, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1016 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1016 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  Core.mk_realises 7864321 (dec_true fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1016 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1542, realises1016⟩
-- 10001110000010010001111: open-extension(metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1070 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) := ⟨fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1070 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)) = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  Core.mk_realises 7901297 (dec_true fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_true fact1547) (dec_true fact1548) (dec_true fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_true fact1555) (dec_false fact1556) (dec_false fact1557) (dec_true fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1070 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MetricFan)), inferInstance, fact1566, realises1070⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1567, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1567) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_false fact1580) (dec_true fact1581) (dec_true fact1582) (dec_true fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1591, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1592, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1592) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_true fact1604) (dec_false fact1605) (dec_true fact1606) (dec_true fact1607) (dec_true fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_true fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1616, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_true fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_false fact1629) (dec_true fact1630) (dec_true fact1631) (dec_true fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_true fact1636) (dec_true fact1637) (dec_true fact1638) (dec_true fact1639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1640, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_true fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_true fact1652) (dec_false fact1653) (dec_true fact1654) (dec_true fact1655) (dec_true fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_true fact1660) (dec_true fact1661) (dec_true fact1662) (dec_true fact1663)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1664, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared01.fact1617, Shared01.fact1619, Shared01.fact1613, Shared01.fact1621, fact1665, fact1666, fact1667, Shared01.fact1592, fact1668, Shared01.fact1593, Shared01.fact1594, Shared01.fact1601, Shared01.fact1597, Shared01.fact1614, Shared01.fact1600, Shared01.fact1596, Shared01.fact1615, Shared01.fact1625, Shared01.fact1603, Shared01.fact1602, Shared01.fact1604, Shared01.fact1616, fact1669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared01.fact1617) (dec_false Shared01.fact1619) (dec_false Shared01.fact1613) (dec_false Shared01.fact1621) (dec_true fact1665) (dec_true fact1666) (dec_true fact1667) (dec_false Shared01.fact1592) (dec_true fact1668) (dec_true Shared01.fact1593) (dec_true Shared01.fact1594) (dec_true Shared01.fact1601) (dec_false Shared01.fact1597) (dec_true Shared01.fact1614) (dec_true Shared01.fact1600) (dec_true Shared01.fact1596) (dec_false Shared01.fact1615) (dec_false Shared01.fact1625) (dec_false Shared01.fact1603) (dec_true Shared01.fact1602) (dec_true Shared01.fact1604) (dec_true Shared01.fact1616) (dec_true fact1669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared01.fact1618, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared02.fact754, Shared03.fact1606, Shared03.fact1608, Shared03.fact1621, Shared03.fact1612, Shared02.fact756, Shared02.fact753, Shared03.fact298, Shared03.fact1613, Shared03.fact1585, Shared03.fact1586, Shared03.fact300, Shared03.fact289, Shared03.fact299, Shared03.fact1592, Shared03.fact1588, Shared03.fact337, Shared03.fact1626, Shared03.fact1597, Shared03.fact310, Shared03.fact1599, Shared03.fact1616, Shared03.fact1628⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared02.fact754) (dec_false Shared03.fact1606) (dec_false Shared03.fact1608) (dec_false Shared03.fact1621) (dec_true Shared03.fact1612) (dec_true Shared02.fact756) (dec_true Shared02.fact753) (dec_true Shared03.fact298) (dec_true Shared03.fact1613) (dec_true Shared03.fact1585) (dec_true Shared03.fact1586) (dec_true Shared03.fact300) (dec_false Shared03.fact289) (dec_true Shared03.fact299) (dec_true Shared03.fact1592) (dec_true Shared03.fact1588) (dec_false Shared03.fact337) (dec_false Shared03.fact1626) (dec_false Shared03.fact1597) (dec_true Shared03.fact310) (dec_true Shared03.fact1599) (dec_true Shared03.fact1616) (dec_true Shared03.fact1628)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact357, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1670, fact1671, fact1673, fact1677, fact1678, fact1672, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1670) (dec_false fact1671) (dec_false fact1673) (dec_false fact1677) (dec_true fact1678) (dec_false fact1672) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_true fact1684) (dec_true fact1685) (dec_true fact1686) (dec_true fact1687) (dec_true fact1688) (dec_false fact1689) (dec_false fact1692) (dec_false fact1693) (dec_true fact1694) (dec_true fact1695) (dec_true fact1696) (dec_true fact1697)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1698, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1699, fact1711, fact1713, fact1716, fact1717, fact1712, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1699) (dec_false fact1711) (dec_false fact1713) (dec_false fact1716) (dec_true fact1717) (dec_false fact1712) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_true fact1723) (dec_true fact1724) (dec_true fact1725) (dec_true fact1726) (dec_true fact1727) (dec_false fact1728) (dec_false fact1730) (dec_false fact1731) (dec_true fact1732) (dec_true fact1733) (dec_true fact1734) (dec_true fact1735)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1736, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1737, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1737) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_true fact1742) (dec_true fact1743) (dec_true fact1744) (dec_false fact1745) (dec_true fact1746) (dec_true fact1747) (dec_true fact1748) (dec_true fact1749) (dec_true fact1750) (dec_true fact1751) (dec_true fact1752) (dec_true fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_true fact1757) (dec_true fact1758) (dec_true fact1759) (dec_true fact1760)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1761, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1762) (dec_false fact1763) (dec_false fact1764) (dec_false fact1765) (dec_true fact1766) (dec_true fact1767) (dec_true fact1768) (dec_true fact1769) (dec_true fact1770) (dec_true fact1771) (dec_true fact1772) (dec_true fact1773) (dec_true fact1774) (dec_true fact1775) (dec_true fact1776) (dec_true fact1777) (dec_false fact1778) (dec_false fact1779) (dec_false fact1780) (dec_true fact1781) (dec_true fact1782) (dec_true fact1783) (dec_true fact1784)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1785, realises1098⟩
-- 11111110000000010101111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1111 : (TopologyByExample.TDSpace TopologyByExample.MetricFan) ∧ (T1Space TopologyByExample.MetricFan) ∧ (TopologyByExample.KCSpace TopologyByExample.MetricFan) ∧ (T2Space TopologyByExample.MetricFan) ∧ (TopologyByExample.DSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.SoberSpace TopologyByExample.MetricFan) ∧ (¬(AlexandrovDiscrete TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (¬(PrespectralSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MetricFan) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MetricFan)) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (¬(Finite TopologyByExample.MetricFan)) ∧ (Countable TopologyByExample.MetricFan) ∧ (FirstCountableTopology TopologyByExample.MetricFan) ∧ (SecondCountableTopology TopologyByExample.MetricFan) ∧ (BaireSpace TopologyByExample.MetricFan) := ⟨Shared03.fact738, Shared03.fact731, Shared03.fact723, Shared03.fact722, Shared03.fact732, Shared03.fact740, Shared03.fact728, Shared03.fact715, Shared03.fact736, Shared03.fact718, Shared03.fact717, Shared03.fact729, Shared03.fact726, Shared03.fact714, Shared03.fact727, Shared03.fact724, Shared03.fact735, fact1786, Shared03.fact733, Shared03.fact730, Shared03.fact734, Shared03.fact737, Shared03.fact720⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1111 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  Core.mk_realises 8028287 (dec_true Shared03.fact738) (dec_true Shared03.fact731) (dec_true Shared03.fact723) (dec_true Shared03.fact722) (dec_true Shared03.fact732) (dec_true Shared03.fact740) (dec_true Shared03.fact728) (dec_false Shared03.fact715) (dec_false Shared03.fact736) (dec_false Shared03.fact718) (dec_false Shared03.fact717) (dec_false Shared03.fact729) (dec_false Shared03.fact726) (dec_false Shared03.fact714) (dec_false Shared03.fact727) (dec_true Shared03.fact724) (dec_false Shared03.fact735) (dec_true fact1786) (dec_false Shared03.fact733) (dec_true Shared03.fact730) (dec_true Shared03.fact734) (dec_true Shared03.fact737) (dec_true Shared03.fact720)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, Shared03.fact739, realises1111⟩
-- 10000000000100000000001: sum(closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov))), duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1197 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1197 : Core.studyRow ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4196353 : Nat).testBit i.val) :=
  Core.mk_realises 4196353 (dec_true fact1787) (dec_false fact1788) (dec_false fact1789) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_true fact1798) (dec_false fact1799) (dec_false fact1800) (dec_false fact1801) (dec_false fact1802) (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_true fact1809)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1810, realises1197⟩
-- 11001000000101000000101: sum(alexandroff-duplicate(cofinite-naturals), long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1241 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) := ⟨fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1241 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)) = (fun i ↦ (5253139 : Nat).testBit i.val) :=
  Core.mk_realises 5253139 (dec_true fact1811) (dec_true fact1812) (dec_false fact1813) (dec_false fact1814) (dec_true fact1815) (dec_false fact1816) (dec_false fact1817) (dec_false fact1818) (dec_false fact1819) (dec_false fact1820) (dec_false fact1821) (dec_true fact1822) (dec_false fact1823) (dec_true fact1824) (dec_false fact1825) (dec_false fact1826) (dec_false fact1827) (dec_false fact1828) (dec_false fact1829) (dec_false fact1830) (dec_true fact1831) (dec_false fact1832) (dec_true fact1833)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1241 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253139 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)), inferInstance, fact1834, realises1241⟩
-- 11001000000000000001111: sum(alexandroff-duplicate(cofinite-naturals), metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1244 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) := ⟨Shared03.fact1450, Shared03.fact1453, Shared03.fact1445, Shared03.fact1455, Shared03.fact1441, Shared03.fact1457, Shared03.fact1448, fact1835, fact1836, fact1837, fact1838, Shared03.fact1438, fact1839, Shared03.fact1446, fact1840, Shared03.fact1437, fact1841, fact1842, fact1843, fact1844, Shared03.fact1443, fact1845, Shared03.fact1434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1244 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (7864339 : Nat).testBit i.val) :=
  Core.mk_realises 7864339 (dec_true Shared03.fact1450) (dec_true Shared03.fact1453) (dec_false Shared03.fact1445) (dec_false Shared03.fact1455) (dec_true Shared03.fact1441) (dec_false Shared03.fact1457) (dec_false Shared03.fact1448) (dec_false fact1835) (dec_false fact1836) (dec_false fact1837) (dec_false fact1838) (dec_false Shared03.fact1438) (dec_false fact1839) (dec_false Shared03.fact1446) (dec_false fact1840) (dec_false Shared03.fact1437) (dec_false fact1841) (dec_false fact1842) (dec_false fact1843) (dec_true fact1844) (dec_true Shared03.fact1443) (dec_true fact1845) (dec_true Shared03.fact1434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1244 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864339 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)), inferInstance, Shared03.fact1452, realises1244⟩
-- 11001000000010000001111: sum(alexandroff-duplicate(cofinite-naturals), cofinite-point(metric-fan))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1245 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) := ⟨Shared00.fact1333, Shared00.fact1335, Shared00.fact1329, Shared00.fact1336, Shared00.fact1327, Shared00.fact1337, Shared00.fact1332, fact1846, fact1847, fact1848, fact1849, Shared00.fact1325, Shared00.fact1323, Shared00.fact1330, Shared00.fact1324, Shared00.fact1322, fact1850, Shared00.fact1338, fact1851, Shared00.fact1326, Shared00.fact1328, Shared00.fact1331, Shared00.fact1321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1245 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) = (fun i ↦ (7868435 : Nat).testBit i.val) :=
  Core.mk_realises 7868435 (dec_true Shared00.fact1333) (dec_true Shared00.fact1335) (dec_false Shared00.fact1329) (dec_false Shared00.fact1336) (dec_true Shared00.fact1327) (dec_false Shared00.fact1337) (dec_false Shared00.fact1332) (dec_false fact1846) (dec_false fact1847) (dec_false fact1848) (dec_false fact1849) (dec_false Shared00.fact1325) (dec_true Shared00.fact1323) (dec_false Shared00.fact1330) (dec_false Shared00.fact1324) (dec_false Shared00.fact1322) (dec_false fact1850) (dec_false Shared00.fact1338) (dec_false fact1851) (dec_true Shared00.fact1326) (dec_true Shared00.fact1328) (dec_true Shared00.fact1331) (dec_true Shared00.fact1321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1245 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868435 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))), inferInstance, Shared00.fact1334, realises1245⟩
-- 00001110100000010001001: many-chains-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1323 : (¬(TopologyByExample.TDSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(T1Space TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(T2Space TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (TopologyByExample.DSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ∧ (TopologyByExample.SoberSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ∧ (¬(AlexandrovDiscrete TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ∧ (¬(TopologyByExample.BSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(CompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(LocallyCompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(PrespectralSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(Finite TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (Countable TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ∧ (¬(FirstCountableTopology TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(SecondCountableTopology TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (BaireSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) := ⟨Shared00.fact652, fact1854, fact1856, fact1857, Shared00.fact646, Shared00.fact645, Shared00.fact643, Shared00.fact635, Shared00.fact648, Shared00.fact637, Shared00.fact636, Shared00.fact633, Shared00.fact640, Shared00.fact634, Shared00.fact641, Shared00.fact639, Shared00.fact650, fact1861, Shared00.fact647, Shared00.fact642, Shared00.fact649, Shared00.fact651, Shared00.fact638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1323 : Core.studyRow (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) = (fun i ↦ (4751728 : Nat).testBit i.val) :=
  Core.mk_realises 4751728 (dec_false Shared00.fact652) (dec_false fact1854) (dec_false fact1856) (dec_false fact1857) (dec_true Shared00.fact646) (dec_true Shared00.fact645) (dec_true Shared00.fact643) (dec_false Shared00.fact635) (dec_true Shared00.fact648) (dec_false Shared00.fact637) (dec_false Shared00.fact636) (dec_false Shared00.fact633) (dec_false Shared00.fact640) (dec_false Shared00.fact634) (dec_false Shared00.fact641) (dec_true Shared00.fact639) (dec_false Shared00.fact650) (dec_false fact1861) (dec_false Shared00.fact647) (dec_true Shared00.fact642) (dec_false Shared00.fact649) (dec_false Shared00.fact651) (dec_true Shared00.fact638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1323 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop), inferInstance, Shared00.fact644, realises1323⟩
-- 00001100100000010001001: sum(many-chains-top-scott, countable-scott-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1403 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T1Space ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T2Space ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(Finite ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (Countable ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (BaireSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space))) := ⟨fact1862, fact1863, fact1864, fact1865, fact1866, fact1867, fact1868, fact1869, fact1870, fact1871, fact1872, fact1873, fact1874, fact1875, fact1876, fact1877, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883, fact1884⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1403 : Core.studyRow ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)) = (fun i ↦ (4751664 : Nat).testBit i.val) :=
  Core.mk_realises 4751664 (dec_false fact1862) (dec_false fact1863) (dec_false fact1864) (dec_false fact1865) (dec_true fact1866) (dec_true fact1867) (dec_false fact1868) (dec_false fact1869) (dec_true fact1870) (dec_false fact1871) (dec_false fact1872) (dec_false fact1873) (dec_false fact1874) (dec_false fact1875) (dec_false fact1876) (dec_true fact1877) (dec_false fact1878) (dec_false fact1879) (dec_false fact1880) (dec_true fact1881) (dec_false fact1882) (dec_false fact1883) (dec_true fact1884)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1403 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)), inferInstance, fact1885, realises1403⟩
-- 00001110100000000001001: sum(many-chains-top-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1408 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (BaireSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact1886, fact1887, fact1888, fact1889, fact1890, fact1891, fact1892, fact1893, fact1894, fact1895, fact1896, fact1897, fact1898, fact1899, fact1900, fact1901, fact1902, fact1903, fact1904, fact1905, fact1906, fact1907, fact1908⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1408 : Core.studyRow ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (4718960 : Nat).testBit i.val) :=
  Core.mk_realises 4718960 (dec_false fact1886) (dec_false fact1887) (dec_false fact1888) (dec_false fact1889) (dec_true fact1890) (dec_true fact1891) (dec_true fact1892) (dec_false fact1893) (dec_true fact1894) (dec_false fact1895) (dec_false fact1896) (dec_false fact1897) (dec_false fact1898) (dec_false fact1899) (dec_false fact1900) (dec_false fact1901) (dec_false fact1902) (dec_false fact1903) (dec_false fact1904) (dec_true fact1905) (dec_false fact1906) (dec_false fact1907) (dec_true fact1908)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1408 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718960 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1909, realises1408⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
