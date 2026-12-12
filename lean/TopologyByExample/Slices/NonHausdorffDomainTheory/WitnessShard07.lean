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
  propLogic83 _ _ _ Shared02.fact304 Shared01.fact748 («conditional_rule.sum-t-d» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp12)) :=
  propLogic24 _ _ _ Shared01.fact725 («conditional_rule.sum-t1» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic20 _ _ _ Shared02.fact705 («conditional_rule.sum-kc-space» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp12)) :=
  propLogic20 _ _ _ Shared02.fact707 («conditional_rule.sum-t2» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp12) :=
  propLogic83 _ _ _ Shared03.fact1237 Shared01.fact717 («conditional_rule.sum-d-space» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic83 _ _ _ Shared02.fact708 Shared01.fact751 («conditional_rule.sum-well-filtered» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic24 _ _ _ Shared01.fact746 («conditional_rule.sum-sober» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic20 _ _ _ Shared02.fact297 («conditional_rule.sum-alexandrov» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic20 _ _ _ Shared02.fact362 («conditional_rule.sum-scott» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic20 _ _ _ Shared02.fact296 («conditional_rule.sum-b-space» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic20 _ _ _ Shared02.fact305 («conditional_rule.sum-c-space» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic24 _ _ _ Shared01.fact714 («conditional_rule.sum-core-compact» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(CompactSpace (sp12)) :=
  propLogic20 _ _ _ Shared03.fact1224 («conditional_rule.sum-compact» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic24 _ _ _ Shared01.fact728 («conditional_rule.sum-locally-compact» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(PrespectralSpace (sp12)) :=
  propLogic20 _ _ _ Shared03.fact1226 («conditional_rule.sum-compact-open-basis» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic20 _ _ _ Shared03.fact1220 («conditional_rule.sum-coherent» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic20 _ _ _ Shared03.fact1241 («conditional_rule.sum-noetherian» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic20 _ _ _ Shared02.fact709 («conditional_rule.sum-zero-dimensional» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(Finite (sp12)) :=
  propLogic20 _ _ _ Shared02.fact345 («conditional_rule.sum-finite» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Countable (sp12)) :=
  propLogic20 _ _ _ Shared03.fact1234 («conditional_rule.sum-countable» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(FirstCountableTopology (sp12)) :=
  propLogic24 _ _ _ Shared01.fact722 («conditional_rule.sum-first-countable» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(SecondCountableTopology (sp12)) :=
  propLogic24 _ _ _ Shared01.fact745 («conditional_rule.sum-second-countable» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(BaireSpace (sp12)) :=
  propLogic24 _ _ _ Shared01.fact697 («conditional_rule.sum-baire» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : T0Space (sp12) :=
  propLogic83 _ _ _ Shared03.fact1246 Shared01.fact749 («conditional_rule.sum-t0» (X := (sp81)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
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
  propLogic65 _ _ _ Shared02.fact705 («conditional_rule.product-kc-space-factors» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact27 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic34 _ _ _ fact26 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := (sp61)))
private theorem fact28 : ¬(T2Space (sp61)) :=
  have _h61 : Nonempty (sp81) := condition24
  have _h62 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic20 _ _ _ Shared02.fact707 («conditional_rule.product-t2» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact29 : ¬(T2Space (sp25)) :=
  propLogic34 _ _ _ fact28 («conditional_rule.sum-t2» (X := (sp80)) (Y := (sp61)))
private theorem fact30 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic34 _ _ _ Shared00.fact137 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := (sp61)))
private theorem fact31 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic34 _ _ _ Shared00.fact127 («conditional_rule.sum-sober» (X := (sp80)) (Y := (sp61)))
private theorem fact32 : ¬(LocallyPathConnectedSpace (sp80)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact33 : ¬(AlexandrovDiscrete (sp80)) :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp80)))
private theorem fact34 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic31 _ _ _ fact33 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := (sp61)))
private theorem fact35 : ¬(TopologyByExample.ScottTopologySpace (sp80)) :=
  propLogic21 _ _ _ Shared02.fact1451 fact33 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp80)))
private theorem fact36 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic31 _ _ _ fact35 («conditional_rule.sum-scott» (X := (sp80)) (Y := (sp61)))
private theorem fact37 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact38 : TopologyByExample.KCSpace (sp80) :=
  propLogic116 _ _ _ _ _ _ _ _ _ _ Shared03.fact918 fact37 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact39 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact40 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact41 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact42 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact43 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ _ fact40 fact42 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact44 : ¬(ZeroDimensionalSpace (sp80)) :=
  propLogic42 _ _ fact43 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact45 : ¬(PrespectralSpace (sp80)) :=
  propLogic53 _ _ _ fact38 fact44 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp80)))
private theorem fact46 : ¬(TopologyByExample.BSpace (sp80)) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp80)))
private theorem fact47 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic31 _ _ _ fact46 («conditional_rule.sum-b-space» (X := (sp80)) (Y := (sp61)))
private theorem fact48 : ¬(TopologyByExample.CSpace (sp80)) :=
  propLogic21 _ _ _ Shared02.fact1451 fact33 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp80)))
private theorem fact49 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic31 _ _ _ fact48 («conditional_rule.sum-c-space» (X := (sp80)) (Y := (sp61)))
private theorem fact50 : ¬(CompactSpace (sp25)) :=
  propLogic34 _ _ _ Shared00.fact84 («conditional_rule.sum-compact» (X := (sp80)) (Y := (sp61)))
private theorem fact51 : TopologyByExample.SoberSpace (sp80) :=
  propLogic78 _ _ _ _ _ _ _ _ _ _ Shared03.fact918 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact52 : LocallyCompactSpace (sp80) :=
  propLogic29 _ _ _ fact51 Shared02.fact1444 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp80)))
private theorem fact53 : LocallyCompactSpace (sp61) :=
  propLogic23 _ _ _ Shared03.fact1228 Shared03.fact189 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact54 : LocallyCompactSpace (sp25) :=
  propLogic40 _ _ _ fact52 fact53 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := (sp61)))
private theorem fact55 : ¬(PrespectralSpace (sp25)) :=
  propLogic31 _ _ _ fact45 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := (sp61)))
private theorem fact56 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic34 _ _ _ Shared00.fact79 («conditional_rule.sum-coherent» (X := (sp80)) (Y := (sp61)))
private theorem fact57 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact58 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact59 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ fact58 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact60 : ¬(TopologicalSpace.NoetherianSpace (sp80)) :=
  propLogic42 _ _ fact59 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact61 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic31 _ _ _ fact60 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := (sp61)))
private theorem fact62 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic31 _ _ _ fact44 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := (sp61)))
private theorem fact63 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ fact58 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact64 : ¬(Finite (sp80)) :=
  propLogic44 _ _ fact63 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact65 : ¬(Finite (sp25)) :=
  propLogic31 _ _ _ fact64 («conditional_rule.sum-finite» (X := (sp80)) (Y := (sp61)))
private theorem fact66 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact67 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ fact66 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact68 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact69 : ¬(Countable (sp80)) :=
  propLogic44 _ _ fact68 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact70 : ¬(Countable (sp25)) :=
  propLogic31 _ _ _ fact69 («conditional_rule.sum-countable» (X := (sp80)) (Y := (sp61)))
private theorem fact71 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact72 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact73 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic59 _ _ _ fact71 fact72 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact74 : ¬(FirstCountableTopology (sp80)) :=
  propLogic157 _ _ _ Shared03.fact920 fact73 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact75 : ¬(FirstCountableTopology (sp25)) :=
  propLogic31 _ _ _ fact74 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := (sp61)))
private theorem fact76 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact77 : ¬(SecondCountableTopology (sp80)) :=
  propLogic42 _ _ fact76 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact78 : ¬(SecondCountableTopology (sp25)) :=
  propLogic31 _ _ _ fact77 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := (sp61)))
private theorem fact79 : ¬(BaireSpace (sp61)) :=
  have _h149 : Nonempty (sp81) := condition24
  have _h150 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic71 _ _ _ _ _ _ _ Shared03.fact727 («conditional_rule.product-baire-transfers» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact80 : ¬(BaireSpace (sp25)) :=
  propLogic34 _ _ _ fact79 («conditional_rule.sum-baire» (X := (sp80)) (Y := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition81 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h156 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h156
private theorem fact82 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h155 : Nonempty (sp81) := condition24
  have _h157 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition81
  propLogic74 _ _ _ Shared03.fact1309 («conditional_rule.product-kc-space-factors» (X := (sp81)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact83 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic38 _ _ _ fact82 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact84 : ¬(T2Space (sp53)) :=
  have _h162 : Nonempty (sp81) := condition24
  have _h163 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition81
  propLogic34 _ _ _ Shared03.fact1324 («conditional_rule.product-t2» (X := (sp81)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact85 : ¬(T2Space (sp20)) :=
  propLogic38 _ _ _ fact84 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact86 : LocallyCompactSpace (sp53) :=
  propLogic33 _ _ _ Shared03.fact1228 Shared03.fact186 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp81)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact87 : LocallyCompactSpace (sp20) :=
  propLogic41 _ _ _ Shared03.fact1103 fact86 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact88 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h172 : Nonempty (sp81) := condition24
  have _h173 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition81
  propLogic34 _ _ _ Shared03.fact1328 («conditional_rule.product-zero-dimensional» (X := (sp81)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact89 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic38 _ _ _ fact88 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact90 : ¬(BaireSpace (sp53)) :=
  have _h178 : Nonempty (sp81) := condition24
  have _h179 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition81
  propLogic80 _ _ _ _ _ _ _ Shared03.fact793 («conditional_rule.product-baire-transfers» (X := (sp81)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact91 : ¬(BaireSpace (sp20)) :=
  propLogic38 _ _ _ fact90 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp53)))
private theorem fact92 : TopologyByExample.TDSpace (sp53) :=
  propLogic33 _ _ _ Shared02.fact304 Shared03.fact810 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp81)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact93 : T1Space (sp53) :=
  propLogic33 _ _ _ Shared03.fact1236 Shared03.fact247 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp81)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact94 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact95 : T1Space TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact94 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact96 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact97 : TopologyByExample.TDSpace (sp74) :=
  propLogic83 _ _ _ Shared01.fact89 fact96 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact98 : T1Space (sp74) :=
  propLogic83 _ _ _ Shared01.fact78 fact95 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact99 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact94 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact100 : TopologyByExample.KCSpace (sp74) :=
  propLogic83 _ _ _ Shared01.fact72 fact99 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact101 : T2Space (sp74) :=
  propLogic83 _ _ _ Shared01.fact71 fact94 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact102 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact103 : TopologyByExample.DSpace (sp74) :=
  propLogic83 _ _ _ Shared01.fact86 fact102 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact104 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic10 _ _ fact99 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact105 : TopologyByExample.WellFilteredSpace (sp74) :=
  propLogic83 _ _ _ Shared01.fact91 fact104 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact106 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact94 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact107 : TopologyByExample.SoberSpace (sp74) :=
  propLogic83 _ _ _ Shared01.fact84 fact106 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact108 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic20 _ _ _ Shared01.fact61 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact109 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic20 _ _ _ Shared01.fact90 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact110 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic20 _ _ _ Shared01.fact65 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact111 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic20 _ _ _ Shared01.fact64 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact112 : ¬(TopologyByExample.CoreCompactSpace (sp74)) :=
  propLogic20 _ _ _ Shared01.fact85 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact113 : ¬(CompactSpace (sp74)) :=
  propLogic20 _ _ _ Shared01.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact114 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic20 _ _ _ Shared01.fact82 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact115 : ¬(PrespectralSpace (sp74)) :=
  propLogic20 _ _ _ Shared01.fact83 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact116 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact117 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic83 _ _ _ Shared01.fact73 fact116 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact118 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic20 _ _ _ Shared01.fact88 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact119 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact120 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact121 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact120 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact122 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic12 _ _ fact121 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp74)) :=
  propLogic24 _ _ _ fact122 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact124 : ¬(Finite (sp74)) :=
  propLogic20 _ _ _ Shared01.fact87 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact125 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact126 : Countable (sp74) :=
  propLogic83 _ _ _ Shared01.fact62 fact125 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact127 : ¬(FirstCountableTopology (sp74)) :=
  propLogic20 _ _ _ Shared01.fact60 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact128 : ¬(SecondCountableTopology (sp74)) :=
  propLogic20 _ _ _ Shared01.fact63 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact129 : TopologyByExample.LocallyCountableSpace TopologyByExample.KirchSpace :=
  propLogic10 _ _ fact125 (fun _ ↦ «conditional_rule.countable-implies-locally-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact130 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition131 : Nonempty TopologyByExample.KirchSpace := by
  have h254 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h254
private theorem fact132 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h255 : Nonempty TopologyByExample.KirchSpace := condition131
  propLogic63 _ _ _ _ fact95 fact129 fact130 (fun _ _ _ ↦ «conditional_rule.baire-locally-countable-t1-implies-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact133 : ¬(BaireSpace (sp74)) :=
  propLogic24 _ _ _ fact132 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact134 : T0Space TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact135 : T0Space (sp74) :=
  propLogic83 _ _ _ Shared01.fact69 fact134 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact136 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic34 _ _ _ Shared02.fact1255 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact137 : ¬(T1Space (sp30)) :=
  propLogic34 _ _ _ Shared02.fact1258 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact138 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic34 _ _ _ Shared02.fact1251 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact139 : ¬(T2Space (sp30)) :=
  propLogic34 _ _ _ Shared02.fact1259 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact140 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic34 _ _ _ Shared02.fact1249 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact141 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic34 _ _ _ Shared02.fact1260 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact142 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic34 _ _ _ Shared02.fact1253 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact143 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic31 _ _ _ Shared03.fact675 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact144 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic31 _ _ _ Shared03.fact703 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact145 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic31 _ _ _ Shared03.fact682 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact146 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic31 _ _ _ Shared03.fact690 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact147 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic40 _ _ _ Shared03.fact695 Shared02.fact1248 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact148 : ¬(CompactSpace (sp30)) :=
  propLogic31 _ _ _ Shared03.fact692 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact149 : LocallyCompactSpace (sp30) :=
  propLogic40 _ _ _ Shared03.fact694 Shared02.fact1252 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact150 : ¬(PrespectralSpace (sp30)) :=
  propLogic31 _ _ _ Shared03.fact681 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact151 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic34 _ _ _ Shared02.fact1244 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact152 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic31 _ _ _ Shared03.fact702 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact153 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic31 _ _ _ Shared03.fact680 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact154 : ¬(Finite (sp30)) :=
  propLogic31 _ _ _ Shared03.fact700 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact155 : ¬(Countable (sp30)) :=
  propLogic31 _ _ _ Shared03.fact698 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact156 : FirstCountableTopology (sp30) :=
  propLogic40 _ _ _ Shared03.fact701 Shared02.fact1250 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact157 : ¬(SecondCountableTopology (sp30)) :=
  propLogic31 _ _ _ Shared03.fact704 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact158 : ¬(BaireSpace (sp30)) :=
  propLogic34 _ _ _ Shared02.fact1243 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact159 : T0Space (sp30) :=
  propLogic40 _ _ _ Shared03.fact705 Shared02.fact1256 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact160 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic34 _ _ _ Shared03.fact1368 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact161 : ¬(T2Space (sp46)) :=
  propLogic34 _ _ _ Shared03.fact1379 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact162 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic34 _ _ _ Shared03.fact1380 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact163 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic34 _ _ _ Shared03.fact1375 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact164 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic31 _ _ _ Shared03.fact675 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact165 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic31 _ _ _ Shared03.fact703 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact166 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic31 _ _ _ Shared03.fact682 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact167 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic31 _ _ _ Shared03.fact690 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact168 : ¬(CompactSpace (sp46)) :=
  propLogic31 _ _ _ Shared03.fact692 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact169 : LocallyCompactSpace (sp46) :=
  propLogic40 _ _ _ Shared03.fact694 Shared03.fact1369 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact170 : ¬(PrespectralSpace (sp46)) :=
  propLogic31 _ _ _ Shared03.fact681 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact171 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic34 _ _ _ Shared03.fact1355 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact172 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic31 _ _ _ Shared03.fact702 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact173 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic31 _ _ _ Shared03.fact680 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact174 : ¬(Finite (sp46)) :=
  propLogic31 _ _ _ Shared03.fact700 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact175 : ¬(BaireSpace (sp46)) :=
  propLogic34 _ _ _ Shared03.fact1350 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact176 : TopologyByExample.TDSpace (sp40) :=
  propLogic41 _ _ _ Shared03.fact689 Shared02.fact1077 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact177 : ¬(T1Space (sp40)) :=
  propLogic38 _ _ _ Shared02.fact1080 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact178 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic38 _ _ _ Shared02.fact1067 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact179 : ¬(T2Space (sp40)) :=
  propLogic38 _ _ _ Shared02.fact1081 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact180 : TopologyByExample.DSpace (sp40) :=
  propLogic41 _ _ _ Shared03.fact699 Shared02.fact1063 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact181 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic38 _ _ _ Shared02.fact1082 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact182 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic38 _ _ _ Shared02.fact1074 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact183 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic37 _ _ _ Shared03.fact675 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact184 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic37 _ _ _ Shared03.fact703 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact185 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic37 _ _ _ Shared03.fact682 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact186 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic37 _ _ _ Shared03.fact690 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact187 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic41 _ _ _ Shared03.fact695 Shared02.fact1059 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact188 : ¬(CompactSpace (sp40)) :=
  propLogic37 _ _ _ Shared03.fact692 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact189 : LocallyCompactSpace (sp40) :=
  propLogic41 _ _ _ Shared03.fact694 Shared02.fact1068 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact190 : ¬(PrespectralSpace (sp40)) :=
  propLogic37 _ _ _ Shared03.fact681 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact191 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic38 _ _ _ Shared02.fact1053 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact192 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic37 _ _ _ Shared03.fact702 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact193 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic37 _ _ _ Shared03.fact680 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact194 : ¬(Finite (sp40)) :=
  propLogic37 _ _ _ Shared03.fact700 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact195 : ¬(Countable (sp40)) :=
  propLogic37 _ _ _ Shared03.fact698 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact196 : FirstCountableTopology (sp40) :=
  propLogic41 _ _ _ Shared03.fact701 Shared02.fact1066 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact197 : ¬(SecondCountableTopology (sp40)) :=
  propLogic37 _ _ _ Shared03.fact704 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact198 : ¬(BaireSpace (sp40)) :=
  propLogic38 _ _ _ Shared02.fact1050 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact199 : T0Space (sp40) :=
  propLogic41 _ _ _ Shared03.fact705 Shared02.fact1078 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact200 : TopologyByExample.TDSpace (sp47) :=
  propLogic41 _ _ _ Shared03.fact689 Shared02.fact837 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact201 : T1Space (sp47) :=
  propLogic41 _ _ _ Shared03.fact671 Shared02.fact1431 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact202 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic38 _ _ _ Shared00.fact1113 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact203 : ¬(T2Space (sp47)) :=
  propLogic38 _ _ _ Shared00.fact1127 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact204 : TopologyByExample.DSpace (sp47) :=
  propLogic41 _ _ _ Shared03.fact699 Shared02.fact815 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact205 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic38 _ _ _ Shared02.fact844 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact206 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic38 _ _ _ Shared02.fact834 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact207 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic37 _ _ _ Shared03.fact675 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact208 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic37 _ _ _ Shared03.fact703 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact209 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic37 _ _ _ Shared03.fact682 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact210 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic37 _ _ _ Shared03.fact690 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact211 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic41 _ _ _ Shared03.fact695 Shared02.fact1415 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact212 : ¬(CompactSpace (sp47)) :=
  propLogic37 _ _ _ Shared03.fact692 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact213 : LocallyCompactSpace (sp47) :=
  propLogic41 _ _ _ Shared03.fact694 Shared00.fact1114 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact214 : ¬(PrespectralSpace (sp47)) :=
  propLogic37 _ _ _ Shared03.fact681 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact215 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic38 _ _ _ Shared02.fact809 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact216 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic37 _ _ _ Shared03.fact702 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact217 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic37 _ _ _ Shared03.fact680 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact218 : ¬(Finite (sp47)) :=
  propLogic37 _ _ _ Shared03.fact700 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact219 : ¬(Countable (sp47)) :=
  propLogic37 _ _ _ Shared03.fact698 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact220 : FirstCountableTopology (sp47) :=
  propLogic41 _ _ _ Shared03.fact701 Shared02.fact822 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact221 : ¬(SecondCountableTopology (sp47)) :=
  propLogic37 _ _ _ Shared03.fact704 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact222 : ¬(BaireSpace (sp47)) :=
  propLogic38 _ _ _ Shared02.fact804 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact223 : T0Space (sp47) :=
  propLogic41 _ _ _ Shared03.fact705 Shared02.fact840 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact224 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic1 _ _ fact136 («conditional_rule.open-extension-t-d» (X := (sp30)))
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
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp30)))
private theorem fact228 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h447 : Nonempty (sp30) := condition226
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp30)))
private theorem fact229 : ¬(T2Space (sp9)) :=
  have _h450 : Nonempty (sp30) := condition226
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp30)))
private theorem fact230 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic1 _ _ fact140 («conditional_rule.open-extension-d-space» (X := (sp30)))
private theorem fact231 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic1 _ _ fact141 («conditional_rule.open-extension-well-filtered» (X := (sp30)))
private theorem fact232 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic1 _ _ fact142 («conditional_rule.open-extension-sober» (X := (sp30)))
private theorem fact233 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic1 _ _ fact143 («conditional_rule.open-extension-alexandrov» (X := (sp30)))
private theorem fact234 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic1 _ _ fact144 («conditional_rule.open-extension-scott» (X := (sp30)))
private theorem fact235 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic1 _ _ fact145 («conditional_rule.open-extension-b-space» (X := (sp30)))
private theorem fact236 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic1 _ _ fact146 («conditional_rule.open-extension-c-space» (X := (sp30)))
private theorem fact237 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic0 _ _ fact147 («conditional_rule.open-extension-core-compact» (X := (sp30)))
private theorem fact238 : CompactSpace (sp9) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp30)))
private theorem fact239 : LocallyCompactSpace (sp9) :=
  propLogic0 _ _ fact149 («conditional_rule.open-extension-locally-compact» (X := (sp30)))
private theorem fact240 : ¬(PrespectralSpace (sp9)) :=
  propLogic1 _ _ fact150 («conditional_rule.open-extension-compact-open-basis» (X := (sp30)))
private theorem fact241 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic1 _ _ fact151 («conditional_rule.open-extension-coherent» (X := (sp30)))
private theorem fact242 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic1 _ _ fact152 («conditional_rule.open-extension-noetherian» (X := (sp30)))
private theorem fact243 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h479 : Nonempty (sp30) := condition226
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact244 : ¬(Finite (sp9)) :=
  propLogic1 _ _ fact154 («conditional_rule.open-extension-finite» (X := (sp30)))
private theorem fact245 : ¬(Countable (sp9)) :=
  propLogic1 _ _ fact155 («conditional_rule.open-extension-countable» (X := (sp30)))
private theorem fact246 : FirstCountableTopology (sp9) :=
  propLogic0 _ _ fact156 («conditional_rule.open-extension-first-countable» (X := (sp30)))
private theorem fact247 : ¬(SecondCountableTopology (sp9)) :=
  propLogic1 _ _ fact157 («conditional_rule.open-extension-second-countable» (X := (sp30)))
private theorem fact248 : ¬(BaireSpace (sp9)) :=
  propLogic1 _ _ fact158 («conditional_rule.open-extension-baire» (X := (sp30)))
private theorem fact249 : T0Space (sp9) :=
  propLogic0 _ _ fact159 («conditional_rule.open-extension-t0» (X := (sp30)))
private theorem fact250 : ¬(TopologyByExample.TDSpace (sp73)) :=
  propLogic24 _ _ _ Shared02.fact1254 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact251 : ¬(T1Space (sp73)) :=
  propLogic24 _ _ _ Shared02.fact1257 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact252 : ¬(TopologyByExample.KCSpace (sp73)) :=
  propLogic24 _ _ _ Shared02.fact1358 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact253 : ¬(T2Space (sp73)) :=
  propLogic24 _ _ _ Shared02.fact1360 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact254 : ¬(TopologyByExample.DSpace (sp73)) :=
  propLogic24 _ _ _ Shared03.fact856 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact255 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  propLogic24 _ _ _ Shared03.fact881 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact256 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic24 _ _ _ Shared03.fact882 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact257 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic20 _ _ _ Shared03.fact675 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact258 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic20 _ _ _ Shared03.fact703 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact259 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic20 _ _ _ Shared03.fact682 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact260 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic20 _ _ _ Shared03.fact690 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact261 : TopologyByExample.CoreCompactSpace (sp73) :=
  propLogic83 _ _ _ Shared03.fact695 Shared02.fact1247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact262 : ¬(CompactSpace (sp73)) :=
  propLogic20 _ _ _ Shared03.fact692 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact263 : LocallyCompactSpace (sp73) :=
  propLogic83 _ _ _ Shared03.fact694 Shared02.fact1246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact264 : ¬(PrespectralSpace (sp73)) :=
  propLogic20 _ _ _ Shared03.fact681 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact265 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic83 _ _ _ Shared03.fact691 Shared03.fact891 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact266 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic20 _ _ _ Shared03.fact702 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact267 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic20 _ _ _ Shared03.fact680 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact268 : ¬(Finite (sp73)) :=
  propLogic20 _ _ _ Shared03.fact700 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact269 : ¬(Countable (sp73)) :=
  propLogic20 _ _ _ Shared03.fact698 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact270 : FirstCountableTopology (sp73) :=
  propLogic83 _ _ _ Shared03.fact701 Shared03.fact860 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact271 : ¬(SecondCountableTopology (sp73)) :=
  propLogic20 _ _ _ Shared03.fact704 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact272 : ¬(BaireSpace (sp73)) :=
  propLogic24 _ _ _ Shared02.fact1241 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact273 : T0Space (sp73) :=
  propLogic83 _ _ _ Shared03.fact705 Shared03.fact880 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact274 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic38 _ _ _ Shared03.fact1824 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact275 : ¬(T1Space (sp52)) :=
  propLogic38 _ _ _ Shared03.fact1829 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact276 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic38 _ _ _ Shared01.fact1095 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact277 : ¬(T2Space (sp52)) :=
  propLogic38 _ _ _ Shared01.fact1098 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact278 : TopologyByExample.DSpace (sp52) :=
  propLogic41 _ _ _ Shared03.fact699 Shared03.fact1819 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact279 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic38 _ _ _ Shared02.fact388 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact280 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic38 _ _ _ Shared02.fact373 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact281 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic37 _ _ _ Shared03.fact675 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact282 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact703 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact283 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact682 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact284 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact690 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact285 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic41 _ _ _ Shared03.fact695 Shared03.fact1816 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact286 : ¬(CompactSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact692 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact287 : LocallyCompactSpace (sp52) :=
  propLogic41 _ _ _ Shared03.fact694 Shared01.fact1096 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact288 : ¬(PrespectralSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact681 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact289 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic41 _ _ _ Shared03.fact691 Shared01.fact1091 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact290 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact702 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact291 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact680 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact292 : ¬(Finite (sp52)) :=
  propLogic37 _ _ _ Shared03.fact700 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact293 : ¬(Countable (sp52)) :=
  propLogic37 _ _ _ Shared03.fact698 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact294 : FirstCountableTopology (sp52) :=
  propLogic41 _ _ _ Shared03.fact701 Shared03.fact1821 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact295 : ¬(SecondCountableTopology (sp52)) :=
  propLogic37 _ _ _ Shared03.fact704 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact296 : ¬(BaireSpace (sp52)) :=
  propLogic38 _ _ _ Shared01.fact1089 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact297 : T0Space (sp52) :=
  propLogic41 _ _ _ Shared03.fact705 Shared03.fact1826 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact298 : TopologyByExample.TDSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact689 Shared00.fact809 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact299 : ¬(T1Space (sp57)) :=
  propLogic24 _ _ _ Shared00.fact811 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact300 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic24 _ _ _ Shared00.fact802 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact301 : ¬(T2Space (sp57)) :=
  propLogic24 _ _ _ Shared00.fact812 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact302 : TopologyByExample.DSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact699 Shared00.fact796 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact303 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic24 _ _ _ Shared00.fact813 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact304 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic24 _ _ _ Shared00.fact807 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact305 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic20 _ _ _ Shared03.fact675 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact306 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact703 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact307 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact682 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact308 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact690 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact309 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact695 Shared00.fact794 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact310 : ¬(CompactSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact692 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact311 : LocallyCompactSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact694 Shared00.fact803 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact312 : ¬(PrespectralSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact681 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact313 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact691 Shared00.fact792 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact314 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact702 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact315 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact680 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact316 : ¬(Finite (sp57)) :=
  propLogic20 _ _ _ Shared03.fact700 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact317 : ¬(Countable (sp57)) :=
  propLogic20 _ _ _ Shared03.fact698 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact318 : FirstCountableTopology (sp57) :=
  propLogic83 _ _ _ Shared03.fact701 Shared00.fact801 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact319 : ¬(SecondCountableTopology (sp57)) :=
  propLogic20 _ _ _ Shared03.fact704 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact320 : ¬(BaireSpace (sp57)) :=
  propLogic24 _ _ _ Shared00.fact789 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact321 : T0Space (sp57) :=
  propLogic83 _ _ _ Shared03.fact705 Shared00.fact810 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact322 : TopologyByExample.TDSpace (sp79) :=
  propLogic40 _ _ _ Shared03.fact689 Shared03.fact1160 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact323 : T1Space (sp79) :=
  propLogic40 _ _ _ Shared03.fact671 Shared03.fact447 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact324 : ¬(TopologyByExample.KCSpace (sp79)) :=
  propLogic34 _ _ _ Shared03.fact1439 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact325 : ¬(T2Space (sp79)) :=
  propLogic34 _ _ _ Shared03.fact451 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact326 : TopologyByExample.DSpace (sp79) :=
  propLogic40 _ _ _ Shared03.fact699 Shared03.fact1137 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact327 : ¬(TopologyByExample.WellFilteredSpace (sp79)) :=
  propLogic34 _ _ _ Shared03.fact444 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact328 : ¬(TopologyByExample.SoberSpace (sp79)) :=
  propLogic34 _ _ _ Shared03.fact445 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact329 : ¬(AlexandrovDiscrete (sp79)) :=
  propLogic34 _ _ _ Shared03.fact1134 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact330 : ¬(TopologyByExample.ScottTopologySpace (sp79)) :=
  propLogic34 _ _ _ Shared03.fact1156 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact331 : ¬(TopologyByExample.BSpace (sp79)) :=
  propLogic34 _ _ _ Shared03.fact1139 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact332 : ¬(TopologyByExample.CSpace (sp79)) :=
  propLogic34 _ _ _ Shared03.fact1138 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact333 : TopologyByExample.CoreCompactSpace (sp79) :=
  propLogic40 _ _ _ Shared03.fact695 Shared03.fact431 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact334 : ¬(CompactSpace (sp79)) :=
  propLogic31 _ _ _ Shared03.fact692 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact335 : LocallyCompactSpace (sp79) :=
  propLogic40 _ _ _ Shared03.fact694 Shared03.fact430 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact336 : ¬(PrespectralSpace (sp79)) :=
  propLogic31 _ _ _ Shared03.fact681 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact337 : TopologyByExample.CoherentSpace (sp79) :=
  propLogic40 _ _ _ Shared03.fact691 Shared02.fact551 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact338 : ¬(TopologicalSpace.NoetherianSpace (sp79)) :=
  propLogic31 _ _ _ Shared03.fact702 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact339 : ¬(ZeroDimensionalSpace (sp79)) :=
  propLogic34 _ _ _ Shared02.fact569 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact340 : ¬(Finite (sp79)) :=
  propLogic34 _ _ _ Shared02.fact562 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact341 : ¬(Countable (sp79)) :=
  propLogic31 _ _ _ Shared03.fact698 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact342 : FirstCountableTopology (sp79) :=
  propLogic40 _ _ _ Shared03.fact701 Shared03.fact440 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact343 : ¬(SecondCountableTopology (sp79)) :=
  propLogic31 _ _ _ Shared03.fact704 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact344 : ¬(BaireSpace (sp79)) :=
  propLogic34 _ _ _ Shared03.fact1144 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact345 : T0Space (sp79) :=
  propLogic40 _ _ _ Shared03.fact705 Shared03.fact448 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact346 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic1 _ _ fact250 («conditional_rule.open-extension-t-d» (X := (sp73)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition347 : Nonempty (sp73) := by
  have h689 : Nonempty TopologyByExample.LongRay := condition225
  let : Nonempty TopologyByExample.LongRay := h689
  have h688 : Nonempty (sp73) := inferInstance
  exact h688
private theorem fact348 : ¬(T1Space (sp44)) :=
  have _h690 : Nonempty (sp73) := condition347
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp73)))
private theorem fact349 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h693 : Nonempty (sp73) := condition347
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp73)))
private theorem fact350 : ¬(T2Space (sp44)) :=
  have _h696 : Nonempty (sp73) := condition347
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp73)))
private theorem fact351 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic1 _ _ fact254 («conditional_rule.open-extension-d-space» (X := (sp73)))
private theorem fact352 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic1 _ _ fact255 («conditional_rule.open-extension-well-filtered» (X := (sp73)))
private theorem fact353 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic1 _ _ fact256 («conditional_rule.open-extension-sober» (X := (sp73)))
private theorem fact354 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic1 _ _ fact257 («conditional_rule.open-extension-alexandrov» (X := (sp73)))
private theorem fact355 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic1 _ _ fact258 («conditional_rule.open-extension-scott» (X := (sp73)))
private theorem fact356 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic1 _ _ fact259 («conditional_rule.open-extension-b-space» (X := (sp73)))
private theorem fact357 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic1 _ _ fact260 («conditional_rule.open-extension-c-space» (X := (sp73)))
private theorem fact358 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic0 _ _ fact261 («conditional_rule.open-extension-core-compact» (X := (sp73)))
private theorem fact359 : CompactSpace (sp44) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp73)))
private theorem fact360 : LocallyCompactSpace (sp44) :=
  propLogic0 _ _ fact263 («conditional_rule.open-extension-locally-compact» (X := (sp73)))
private theorem fact361 : ¬(PrespectralSpace (sp44)) :=
  propLogic1 _ _ fact264 («conditional_rule.open-extension-compact-open-basis» (X := (sp73)))
private theorem fact362 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic0 _ _ fact265 («conditional_rule.open-extension-coherent» (X := (sp73)))
private theorem fact363 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic1 _ _ fact266 («conditional_rule.open-extension-noetherian» (X := (sp73)))
private theorem fact364 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h725 : Nonempty (sp73) := condition347
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact365 : ¬(Finite (sp44)) :=
  propLogic1 _ _ fact268 («conditional_rule.open-extension-finite» (X := (sp73)))
private theorem fact366 : ¬(Countable (sp44)) :=
  propLogic1 _ _ fact269 («conditional_rule.open-extension-countable» (X := (sp73)))
private theorem fact367 : FirstCountableTopology (sp44) :=
  propLogic0 _ _ fact270 («conditional_rule.open-extension-first-countable» (X := (sp73)))
private theorem fact368 : ¬(SecondCountableTopology (sp44)) :=
  propLogic1 _ _ fact271 («conditional_rule.open-extension-second-countable» (X := (sp73)))
private theorem fact369 : ¬(BaireSpace (sp44)) :=
  propLogic1 _ _ fact272 («conditional_rule.open-extension-baire» (X := (sp73)))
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
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp79)))
private theorem fact374 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h747 : Nonempty (sp79) := condition372
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp79)))
private theorem fact375 : ¬(T2Space (sp58)) :=
  have _h750 : Nonempty (sp79) := condition372
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp79)))
private theorem fact376 : TopologyByExample.DSpace (sp58) :=
  propLogic0 _ _ fact326 («conditional_rule.open-extension-d-space» (X := (sp79)))
private theorem fact377 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic1 _ _ fact327 («conditional_rule.open-extension-well-filtered» (X := (sp79)))
private theorem fact378 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic1 _ _ fact328 («conditional_rule.open-extension-sober» (X := (sp79)))
private theorem fact379 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic1 _ _ fact329 («conditional_rule.open-extension-alexandrov» (X := (sp79)))
private theorem fact380 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic1 _ _ fact330 («conditional_rule.open-extension-scott» (X := (sp79)))
private theorem fact381 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic1 _ _ fact331 («conditional_rule.open-extension-b-space» (X := (sp79)))
private theorem fact382 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic1 _ _ fact332 («conditional_rule.open-extension-c-space» (X := (sp79)))
private theorem fact383 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic0 _ _ fact333 («conditional_rule.open-extension-core-compact» (X := (sp79)))
private theorem fact384 : CompactSpace (sp58) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp79)))
private theorem fact385 : LocallyCompactSpace (sp58) :=
  propLogic0 _ _ fact335 («conditional_rule.open-extension-locally-compact» (X := (sp79)))
private theorem fact386 : ¬(PrespectralSpace (sp58)) :=
  propLogic1 _ _ fact336 («conditional_rule.open-extension-compact-open-basis» (X := (sp79)))
private theorem fact387 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic0 _ _ fact337 («conditional_rule.open-extension-coherent» (X := (sp79)))
private theorem fact388 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic1 _ _ fact338 («conditional_rule.open-extension-noetherian» (X := (sp79)))
private theorem fact389 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h779 : Nonempty (sp79) := condition372
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp79)))
private theorem fact390 : ¬(Finite (sp58)) :=
  propLogic1 _ _ fact340 («conditional_rule.open-extension-finite» (X := (sp79)))
private theorem fact391 : ¬(Countable (sp58)) :=
  propLogic1 _ _ fact341 («conditional_rule.open-extension-countable» (X := (sp79)))
private theorem fact392 : FirstCountableTopology (sp58) :=
  propLogic0 _ _ fact342 («conditional_rule.open-extension-first-countable» (X := (sp79)))
private theorem fact393 : ¬(SecondCountableTopology (sp58)) :=
  propLogic1 _ _ fact343 («conditional_rule.open-extension-second-countable» (X := (sp79)))
private theorem fact394 : ¬(BaireSpace (sp58)) :=
  propLogic1 _ _ fact344 («conditional_rule.open-extension-baire» (X := (sp79)))
private theorem fact395 : T0Space (sp58) :=
  propLogic0 _ _ fact345 («conditional_rule.open-extension-t0» (X := (sp79)))
private theorem fact396 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h794 : Nonempty (sp81) := condition24
  have _h795 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic20 _ _ _ Shared02.fact709 («conditional_rule.product-zero-dimensional» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact397 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic37 _ _ _ Shared02.fact705 («conditional_rule.sum-kc-space» (X := (sp81)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact398 : ¬(T2Space (sp35)) :=
  propLogic37 _ _ _ Shared02.fact707 («conditional_rule.sum-t2» (X := (sp81)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact399 : LocallyCompactSpace (sp35) :=
  propLogic41 _ _ _ Shared03.fact1228 Shared01.fact1096 («conditional_rule.sum-locally-compact» (X := (sp81)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact400 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic37 _ _ _ Shared02.fact709 («conditional_rule.sum-zero-dimensional» (X := (sp81)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact401 : ¬(BaireSpace (sp35)) :=
  propLogic38 _ _ _ Shared01.fact1089 («conditional_rule.sum-baire» (X := (sp81)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact402 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic37 _ _ _ Shared03.fact145 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact403 : ¬(T1Space (sp6)) :=
  propLogic37 _ _ _ Shared03.fact1828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact404 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic37 _ _ _ Shared02.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact405 : ¬(T2Space (sp6)) :=
  propLogic37 _ _ _ Shared02.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact406 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic38 _ _ _ Shared02.fact965 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact407 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic38 _ _ _ fact406 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact408 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic38 _ _ _ Shared02.fact981 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact409 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic38 _ _ _ fact408 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact410 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic38 _ _ _ Shared02.fact974 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact411 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic38 _ _ _ fact410 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact412 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic37 _ _ _ Shared03.fact146 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact413 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic38 _ _ _ Shared02.fact972 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact414 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic38 _ _ _ fact413 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact415 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic38 _ _ _ Shared02.fact951 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact416 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic38 _ _ _ fact415 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact417 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic38 _ _ _ Shared02.fact954 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact418 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic38 _ _ _ fact417 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact419 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic41 _ _ _ Shared03.fact184 Shared02.fact963 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact420 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic41 _ _ _ Shared03.fact181 fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact421 : ¬(CompactSpace (sp29)) :=
  propLogic37 _ _ _ Shared03.fact174 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact422 : ¬(CompactSpace (sp6)) :=
  propLogic38 _ _ _ fact421 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact423 : LocallyCompactSpace (sp29) :=
  propLogic41 _ _ _ Shared03.fact183 Shared02.fact970 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact424 : LocallyCompactSpace (sp6) :=
  propLogic41 _ _ _ Shared03.fact180 fact423 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact425 : PrespectralSpace (sp29) :=
  propLogic41 _ _ _ Shared03.fact1570 Shared02.fact960 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact426 : PrespectralSpace (sp6) :=
  propLogic41 _ _ _ Shared03.fact1022 fact425 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact427 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic38 _ _ _ Shared02.fact955 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact428 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic38 _ _ _ fact427 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic37 _ _ _ Shared03.fact223 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact430 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic38 _ _ _ fact429 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact431 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic37 _ _ _ Shared02.fact1316 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact432 : ¬(Finite (sp6)) :=
  propLogic37 _ _ _ Shared03.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact433 : ¬(Countable (sp29)) :=
  propLogic38 _ _ _ Shared02.fact964 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact434 : ¬(Countable (sp6)) :=
  propLogic38 _ _ _ fact433 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact435 : FirstCountableTopology (sp29) :=
  propLogic41 _ _ _ Shared03.fact1576 Shared02.fact967 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact436 : FirstCountableTopology (sp6) :=
  propLogic41 _ _ _ Shared03.fact1027 fact435 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact437 : SecondCountableTopology (sp29) :=
  propLogic41 _ _ _ Shared03.fact1589 Shared02.fact973 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact438 : SecondCountableTopology (sp6) :=
  propLogic41 _ _ _ Shared03.fact1026 fact437 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact439 : ¬(BaireSpace (sp29)) :=
  propLogic38 _ _ _ Shared02.fact953 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact440 : ¬(BaireSpace (sp6)) :=
  propLogic38 _ _ _ fact439 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact441 : T0Space (sp29) :=
  propLogic41 _ _ _ Shared03.fact246 Shared02.fact976 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact442 : T0Space (sp6) :=
  propLogic41 _ _ _ Shared03.fact144 fact441 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp29)))
private theorem fact443 : TopologyByExample.TDSpace (sp29) :=
  propLogic41 _ _ _ Shared02.fact699 Shared02.fact975 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact444 : ¬(T1Space (sp29)) :=
  propLogic37 _ _ _ Shared03.fact1583 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact445 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic37 _ _ _ Shared03.fact1585 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact446 : ¬(T2Space (sp29)) :=
  propLogic37 _ _ _ Shared03.fact1594 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact447 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic38 _ _ _ Shared02.fact950 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact448 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic37 _ _ _ Shared03.fact1598 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact449 : ¬(Finite (sp29)) :=
  propLogic37 _ _ _ Shared03.fact1574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic20 _ _ _ Shared03.fact1824 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact451 : ¬(T1Space (sp11)) :=
  propLogic20 _ _ _ Shared03.fact1829 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact452 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic20 _ _ _ Shared01.fact1095 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact453 : ¬(T2Space (sp11)) :=
  propLogic20 _ _ _ Shared01.fact1098 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact454 : TopologyByExample.DSpace (sp60) :=
  propLogic33 _ _ _ Shared03.fact1704 Shared03.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact455 : TopologyByExample.DSpace (sp11) :=
  propLogic83 _ _ _ Shared03.fact1819 fact454 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact456 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic20 _ _ _ Shared02.fact388 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact457 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic20 _ _ _ Shared02.fact373 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact458 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic20 _ _ _ Shared01.fact369 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact459 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic20 _ _ _ Shared01.fact416 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact460 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic20 _ _ _ Shared01.fact375 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact461 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic20 _ _ _ Shared01.fact379 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact462 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic33 _ _ _ Shared03.fact184 Shared03.fact13 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact463 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic83 _ _ _ Shared03.fact1816 fact462 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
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
  propLogic31 _ _ _ Shared03.fact174 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact467 : ¬(CompactSpace (sp11)) :=
  propLogic24 _ _ _ fact466 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact468 : LocallyCompactSpace (sp60) :=
  propLogic33 _ _ _ Shared03.fact183 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact469 : LocallyCompactSpace (sp11) :=
  propLogic83 _ _ _ Shared01.fact1096 fact468 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact470 : PrespectralSpace (sp60) :=
  propLogic33 _ _ _ Shared03.fact1570 Shared03.fact6 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact471 : PrespectralSpace (sp11) :=
  propLogic83 _ _ _ Shared01.fact1092 fact470 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact472 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h949 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h950 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic73 _ _ _ _ _ Shared03.fact11 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact473 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic24 _ _ _ fact472 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact474 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h955 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h956 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic34 _ _ _ Shared03.fact20 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact475 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic24 _ _ _ fact474 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact476 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic20 _ _ _ Shared01.fact1100 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact477 : ¬(Finite (sp11)) :=
  propLogic20 _ _ _ Shared01.fact401 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact478 : ¬(Countable (sp60)) :=
  have _h965 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h966 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic34 _ _ _ Shared03.fact14 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact479 : ¬(Countable (sp11)) :=
  propLogic24 _ _ _ fact478 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact480 : FirstCountableTopology (sp60) :=
  propLogic33 _ _ _ Shared03.fact1576 Shared03.fact18 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact481 : FirstCountableTopology (sp11) :=
  propLogic83 _ _ _ Shared03.fact1821 fact480 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact482 : SecondCountableTopology (sp60) :=
  propLogic33 _ _ _ Shared03.fact1589 Shared03.fact17 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact483 : SecondCountableTopology (sp11) :=
  propLogic83 _ _ _ Shared02.fact366 fact482 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact484 : ¬(BaireSpace (sp11)) :=
  propLogic20 _ _ _ Shared01.fact1089 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact485 : T0Space (sp60) :=
  propLogic33 _ _ _ Shared03.fact246 Shared03.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact486 : T0Space (sp11) :=
  propLogic83 _ _ _ Shared03.fact1826 fact485 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp60)))
private theorem fact487 : TopologyByExample.TDSpace (sp38) :=
  propLogic41 _ _ _ Shared02.fact699 Shared02.fact837 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact488 : ¬(T1Space (sp38)) :=
  propLogic37 _ _ _ Shared03.fact1583 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact489 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic37 _ _ _ Shared03.fact1585 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact490 : ¬(T2Space (sp38)) :=
  propLogic37 _ _ _ Shared03.fact1594 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact491 : TopologyByExample.DSpace (sp38) :=
  propLogic41 _ _ _ Shared03.fact1704 Shared02.fact815 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact492 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic38 _ _ _ Shared02.fact844 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact493 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic38 _ _ _ Shared02.fact834 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact494 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic38 _ _ _ Shared02.fact798 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact495 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic38 _ _ _ Shared02.fact830 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact496 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic38 _ _ _ Shared02.fact802 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact497 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic38 _ _ _ Shared02.fact806 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact498 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic41 _ _ _ Shared03.fact184 Shared02.fact1415 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact499 : ¬(CompactSpace (sp38)) :=
  propLogic37 _ _ _ Shared03.fact174 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact500 : LocallyCompactSpace (sp38) :=
  propLogic41 _ _ _ Shared03.fact183 Shared00.fact1114 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact501 : PrespectralSpace (sp38) :=
  propLogic41 _ _ _ Shared03.fact1570 Shared00.fact1099 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact502 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic38 _ _ _ Shared02.fact809 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact503 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic37 _ _ _ Shared03.fact223 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact504 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic37 _ _ _ Shared03.fact1598 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact505 : ¬(Finite (sp38)) :=
  propLogic37 _ _ _ Shared03.fact1574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact506 : ¬(Countable (sp38)) :=
  propLogic38 _ _ _ Shared02.fact812 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact507 : FirstCountableTopology (sp38) :=
  propLogic41 _ _ _ Shared03.fact1576 Shared02.fact822 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact508 : SecondCountableTopology (sp38) :=
  propLogic41 _ _ _ Shared03.fact1589 Shared02.fact832 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact509 : ¬(BaireSpace (sp38)) :=
  propLogic38 _ _ _ Shared02.fact804 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact510 : T0Space (sp38) :=
  propLogic41 _ _ _ Shared03.fact246 Shared02.fact840 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact511 : TopologyByExample.TDSpace (sp71) :=
  propLogic83 _ _ _ Shared00.fact714 Shared03.fact738 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact512 : ¬(T1Space (sp71)) :=
  propLogic24 _ _ _ Shared03.fact739 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact513 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic24 _ _ _ Shared03.fact733 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact514 : ¬(T2Space (sp71)) :=
  propLogic24 _ _ _ Shared03.fact740 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact515 : ¬(TopologyByExample.DSpace (sp71)) :=
  propLogic24 _ _ _ Shared03.fact203 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact516 : ¬(TopologyByExample.WellFilteredSpace (sp71)) :=
  propLogic24 _ _ _ Shared03.fact736 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact517 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  propLogic24 _ _ _ Shared03.fact737 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact518 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic20 _ _ _ Shared00.fact687 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact519 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic20 _ _ _ Shared00.fact715 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact520 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic20 _ _ _ Shared00.fact693 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact521 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic20 _ _ _ Shared00.fact692 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact522 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  propLogic20 _ _ _ Shared00.fact704 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact523 : ¬(CompactSpace (sp71)) :=
  propLogic20 _ _ _ Shared00.fact699 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact524 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic20 _ _ _ Shared00.fact691 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact525 : ¬(PrespectralSpace (sp71)) :=
  propLogic20 _ _ _ Shared00.fact700 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact526 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic83 _ _ _ Shared00.fact696 Shared03.fact729 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact527 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic20 _ _ _ Shared00.fact713 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact528 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic20 _ _ _ Shared00.fact718 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact529 : ¬(Finite (sp71)) :=
  propLogic20 _ _ _ Shared00.fact710 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact530 : ¬(Countable (sp71)) :=
  propLogic20 _ _ _ Shared00.fact707 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact531 : FirstCountableTopology (sp71) :=
  propLogic83 _ _ _ Shared00.fact712 Shared03.fact732 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact532 : SecondCountableTopology (sp71) :=
  propLogic83 _ _ _ Shared00.fact711 Shared03.fact735 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact533 : ¬(BaireSpace (sp71)) :=
  propLogic24 _ _ _ Shared03.fact727 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact534 : T0Space (sp71) :=
  propLogic83 _ _ _ Shared00.fact716 Shared03.fact249 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact535 : TopologyByExample.TDSpace (sp43) :=
  propLogic0 _ _ fact511 («conditional_rule.open-extension-t-d» (X := (sp71)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition536 : Nonempty (sp71) := by
  have h1083 : Nonempty TopologyByExample.NatUpperSpace := condition25
  let : Nonempty TopologyByExample.NatUpperSpace := h1083
  have h1082 : Nonempty (sp71) := inferInstance
  exact h1082
private theorem fact537 : ¬(T1Space (sp43)) :=
  have _h1084 : Nonempty (sp71) := condition536
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp71)))
private theorem fact538 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h1087 : Nonempty (sp71) := condition536
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp71)))
private theorem fact539 : ¬(T2Space (sp43)) :=
  have _h1090 : Nonempty (sp71) := condition536
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp71)))
private theorem fact540 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic1 _ _ fact515 («conditional_rule.open-extension-d-space» (X := (sp71)))
private theorem fact541 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic1 _ _ fact516 («conditional_rule.open-extension-well-filtered» (X := (sp71)))
private theorem fact542 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic1 _ _ fact517 («conditional_rule.open-extension-sober» (X := (sp71)))
private theorem fact543 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic1 _ _ fact518 («conditional_rule.open-extension-alexandrov» (X := (sp71)))
private theorem fact544 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic1 _ _ fact519 («conditional_rule.open-extension-scott» (X := (sp71)))
private theorem fact545 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic1 _ _ fact520 («conditional_rule.open-extension-b-space» (X := (sp71)))
private theorem fact546 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic1 _ _ fact521 («conditional_rule.open-extension-c-space» (X := (sp71)))
private theorem fact547 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic1 _ _ fact522 («conditional_rule.open-extension-core-compact» (X := (sp71)))
private theorem fact548 : CompactSpace (sp43) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp71)))
private theorem fact549 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic1 _ _ fact524 («conditional_rule.open-extension-locally-compact» (X := (sp71)))
private theorem fact550 : ¬(PrespectralSpace (sp43)) :=
  propLogic1 _ _ fact525 («conditional_rule.open-extension-compact-open-basis» (X := (sp71)))
private theorem fact551 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic0 _ _ fact526 («conditional_rule.open-extension-coherent» (X := (sp71)))
private theorem fact552 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic1 _ _ fact527 («conditional_rule.open-extension-noetherian» (X := (sp71)))
private theorem fact553 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h1119 : Nonempty (sp71) := condition536
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact554 : ¬(Finite (sp43)) :=
  propLogic1 _ _ fact529 («conditional_rule.open-extension-finite» (X := (sp71)))
private theorem fact555 : ¬(Countable (sp43)) :=
  propLogic1 _ _ fact530 («conditional_rule.open-extension-countable» (X := (sp71)))
private theorem fact556 : FirstCountableTopology (sp43) :=
  propLogic0 _ _ fact531 («conditional_rule.open-extension-first-countable» (X := (sp71)))
private theorem fact557 : SecondCountableTopology (sp43) :=
  propLogic0 _ _ fact532 («conditional_rule.open-extension-second-countable» (X := (sp71)))
private theorem fact558 : ¬(BaireSpace (sp43)) :=
  propLogic1 _ _ fact533 («conditional_rule.open-extension-baire» (X := (sp71)))
private theorem fact559 : T0Space (sp43) :=
  propLogic0 _ _ fact534 («conditional_rule.open-extension-t0» (X := (sp71)))
private theorem fact560 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact561 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KirchSpace) := TopologyByExample.ArithProgSpace.not_fixedPointProperty
private theorem fact562 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1136 : Nonempty TopologyByExample.KirchSpace := condition131
  propLogic12 _ _ fact561 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.KirchSpace)))
private theorem fact563 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic59 _ _ _ fact560 fact562 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact564 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic3 _ _ _ fact95 fact563 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact565 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact566 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic28 _ _ _ fact94 fact120 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact567 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact566 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact568 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic50 _ _ _ _ fact125 fact565 fact567 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact569 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact567 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact570 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact569 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact571 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic17 _ _ _ fact106 fact567 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact572 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic161 _ _ _ _ fact565 fact94 fact120 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact573 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact572 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact574 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact567 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact575 : ¬(TopologyByExample.CountableEndomorphisms TopologyByExample.KirchSpace) := TopologyByExample.MoreEndomorphisms.kirch
private theorem fact576 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic12 _ _ fact575 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.KirchSpace)))
private theorem fact577 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic19 _ _ _ fact99 fact576 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.KirchSpace)))
private theorem fact578 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic14 _ _ _ fact125 fact565 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact579 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic37 _ _ _ Shared03.fact145 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact580 : ¬(T1Space (sp15)) :=
  propLogic37 _ _ _ Shared03.fact1828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact581 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic37 _ _ _ Shared02.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact582 : ¬(T2Space (sp15)) :=
  propLogic37 _ _ _ Shared02.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact583 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact1153 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact584 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic38 _ _ _ fact583 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact585 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact1163 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact586 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic38 _ _ _ fact585 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact587 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact1159 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact588 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic38 _ _ _ fact587 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact589 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic37 _ _ _ Shared03.fact146 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact590 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact1157 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact591 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic38 _ _ _ fact590 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact592 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact1140 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact593 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic38 _ _ _ fact592 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact594 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact1146 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact595 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic38 _ _ _ fact594 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact596 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic41 _ _ _ Shared03.fact184 Shared03.fact1151 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact597 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic41 _ _ _ Shared03.fact181 fact596 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact598 : ¬(CompactSpace (sp48)) :=
  propLogic37 _ _ _ Shared03.fact174 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact599 : ¬(CompactSpace (sp15)) :=
  propLogic38 _ _ _ fact598 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact600 : LocallyCompactSpace (sp48) :=
  propLogic41 _ _ _ Shared03.fact183 Shared03.fact1155 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact601 : LocallyCompactSpace (sp15) :=
  propLogic41 _ _ _ Shared03.fact180 fact600 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact602 : PrespectralSpace (sp48) :=
  propLogic41 _ _ _ Shared03.fact1570 Shared03.fact1150 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact603 : PrespectralSpace (sp15) :=
  propLogic41 _ _ _ Shared03.fact1022 fact602 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact604 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic41 _ _ _ Shared03.fact164 Shared03.fact1148 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact605 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic41 _ _ _ Shared03.fact163 fact604 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact606 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic37 _ _ _ Shared03.fact223 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact607 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic38 _ _ _ fact606 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact608 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic37 _ _ _ Shared02.fact1316 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact609 : ¬(Finite (sp15)) :=
  propLogic37 _ _ _ Shared03.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact610 : Countable (sp48) :=
  propLogic41 _ _ _ Shared03.fact196 Shared03.fact1152 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact611 : Countable (sp15) :=
  propLogic41 _ _ _ Shared03.fact195 fact610 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact612 : FirstCountableTopology (sp48) :=
  propLogic41 _ _ _ Shared03.fact1576 Shared03.fact1154 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact613 : FirstCountableTopology (sp15) :=
  propLogic41 _ _ _ Shared03.fact1027 fact612 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact614 : SecondCountableTopology (sp48) :=
  propLogic41 _ _ _ Shared03.fact1589 Shared03.fact1158 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact615 : SecondCountableTopology (sp15) :=
  propLogic41 _ _ _ Shared03.fact1026 fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact616 : ¬(BaireSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact1145 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact617 : ¬(BaireSpace (sp15)) :=
  propLogic38 _ _ _ fact616 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact618 : T0Space (sp48) :=
  propLogic41 _ _ _ Shared03.fact246 Shared03.fact1162 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact619 : T0Space (sp15) :=
  propLogic41 _ _ _ Shared03.fact144 fact618 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact620 : TopologyByExample.TDSpace (sp48) :=
  propLogic41 _ _ _ Shared02.fact699 Shared03.fact1161 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact621 : ¬(T1Space (sp48)) :=
  propLogic37 _ _ _ Shared03.fact1583 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact622 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic37 _ _ _ Shared03.fact1585 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact623 : ¬(T2Space (sp48)) :=
  propLogic37 _ _ _ Shared03.fact1594 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact624 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic38 _ _ _ Shared03.fact1136 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact625 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic37 _ _ _ Shared03.fact1598 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact626 : ¬(Finite (sp48)) :=
  propLogic37 _ _ _ Shared03.fact1574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact627 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic38 _ _ _ Shared03.fact1824 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact628 : ¬(T1Space (sp45)) :=
  propLogic37 _ _ _ Shared03.fact1583 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact629 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic37 _ _ _ Shared03.fact1585 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact630 : ¬(T2Space (sp45)) :=
  propLogic37 _ _ _ Shared03.fact1594 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact631 : TopologyByExample.DSpace (sp45) :=
  propLogic41 _ _ _ Shared03.fact1704 Shared03.fact1819 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact632 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic38 _ _ _ Shared02.fact388 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact633 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic38 _ _ _ Shared02.fact373 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact634 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic38 _ _ _ Shared01.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact635 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic38 _ _ _ Shared01.fact416 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact636 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic38 _ _ _ Shared01.fact375 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact637 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic38 _ _ _ Shared01.fact379 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact638 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic41 _ _ _ Shared03.fact184 Shared03.fact1816 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact639 : ¬(CompactSpace (sp45)) :=
  propLogic37 _ _ _ Shared03.fact174 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact640 : LocallyCompactSpace (sp45) :=
  propLogic41 _ _ _ Shared03.fact183 Shared01.fact1096 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact641 : PrespectralSpace (sp45) :=
  propLogic41 _ _ _ Shared03.fact1570 Shared01.fact1092 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact642 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic41 _ _ _ Shared03.fact164 Shared01.fact1091 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact643 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic37 _ _ _ Shared03.fact223 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact644 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic37 _ _ _ Shared03.fact1598 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact645 : ¬(Finite (sp45)) :=
  propLogic37 _ _ _ Shared03.fact1574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact646 : Countable (sp45) :=
  propLogic41 _ _ _ Shared03.fact196 Shared01.fact1093 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact647 : FirstCountableTopology (sp45) :=
  propLogic41 _ _ _ Shared03.fact1576 Shared03.fact1821 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact648 : SecondCountableTopology (sp45) :=
  propLogic41 _ _ _ Shared03.fact1589 Shared02.fact366 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact649 : ¬(BaireSpace (sp45)) :=
  propLogic38 _ _ _ Shared01.fact1089 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact650 : T0Space (sp45) :=
  propLogic41 _ _ _ Shared03.fact246 Shared03.fact1826 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact651 : TopologyByExample.TDSpace (sp78) :=
  propLogic40 _ _ _ Shared02.fact699 Shared03.fact1160 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact652 : ¬(T1Space (sp78)) :=
  propLogic31 _ _ _ Shared03.fact1583 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact653 : ¬(TopologyByExample.KCSpace (sp78)) :=
  propLogic34 _ _ _ Shared03.fact1439 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact654 : ¬(T2Space (sp78)) :=
  propLogic34 _ _ _ Shared03.fact451 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact655 : TopologyByExample.DSpace (sp78) :=
  propLogic40 _ _ _ Shared03.fact1704 Shared03.fact1137 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact656 : ¬(TopologyByExample.WellFilteredSpace (sp78)) :=
  propLogic34 _ _ _ Shared03.fact444 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact657 : ¬(TopologyByExample.SoberSpace (sp78)) :=
  propLogic34 _ _ _ Shared03.fact445 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact658 : ¬(AlexandrovDiscrete (sp78)) :=
  propLogic34 _ _ _ Shared03.fact1134 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact659 : ¬(TopologyByExample.ScottTopologySpace (sp78)) :=
  propLogic34 _ _ _ Shared03.fact1156 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact660 : ¬(TopologyByExample.BSpace (sp78)) :=
  propLogic34 _ _ _ Shared03.fact1139 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact661 : ¬(TopologyByExample.CSpace (sp78)) :=
  propLogic34 _ _ _ Shared03.fact1138 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact662 : TopologyByExample.CoreCompactSpace (sp78) :=
  propLogic40 _ _ _ Shared03.fact184 Shared03.fact431 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact663 : ¬(CompactSpace (sp78)) :=
  propLogic31 _ _ _ Shared03.fact174 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact664 : LocallyCompactSpace (sp78) :=
  propLogic40 _ _ _ Shared03.fact183 Shared03.fact430 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact665 : PrespectralSpace (sp78) :=
  propLogic40 _ _ _ Shared03.fact1570 Shared03.fact428 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact666 : TopologyByExample.CoherentSpace (sp78) :=
  propLogic40 _ _ _ Shared03.fact164 Shared02.fact551 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact667 : ¬(TopologicalSpace.NoetherianSpace (sp78)) :=
  propLogic31 _ _ _ Shared03.fact223 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact668 : ¬(ZeroDimensionalSpace (sp78)) :=
  propLogic34 _ _ _ Shared02.fact569 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact669 : ¬(Finite (sp78)) :=
  propLogic34 _ _ _ Shared02.fact562 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact670 : Countable (sp78) :=
  propLogic40 _ _ _ Shared03.fact196 Shared03.fact1141 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact671 : FirstCountableTopology (sp78) :=
  propLogic40 _ _ _ Shared03.fact1576 Shared03.fact440 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact672 : SecondCountableTopology (sp78) :=
  propLogic40 _ _ _ Shared03.fact1589 Shared03.fact439 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact673 : ¬(BaireSpace (sp78)) :=
  propLogic34 _ _ _ Shared03.fact1144 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact674 : T0Space (sp78) :=
  propLogic40 _ _ _ Shared03.fact246 Shared03.fact448 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact675 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic37 _ _ _ Shared03.fact145 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact676 : ¬(T1Space (sp31)) :=
  propLogic37 _ _ _ Shared03.fact1828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact677 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic37 _ _ _ Shared02.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact678 : ¬(T2Space (sp31)) :=
  propLogic37 _ _ _ Shared02.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact679 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic38 _ _ _ Shared00.fact1543 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact680 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic38 _ _ _ Shared00.fact1570 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact681 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic38 _ _ _ Shared00.fact1565 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact682 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic37 _ _ _ Shared03.fact146 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact683 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic41 _ _ _ Shared02.fact1503 Shared00.fact1562 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact684 : TopologyByExample.BSpace (sp69) :=
  propLogic83 _ _ _ Shared03.fact1564 Shared03.fact726 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact685 : TopologyByExample.BSpace (sp31) :=
  propLogic41 _ _ _ Shared03.fact178 fact684 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact686 : TopologyByExample.CSpace (sp31) :=
  propLogic41 _ _ _ Shared03.fact179 Shared00.fact1534 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact687 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic41 _ _ _ Shared03.fact181 Shared00.fact1541 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact688 : ¬(CompactSpace (sp31)) :=
  propLogic38 _ _ _ Shared00.fact1538 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact689 : LocallyCompactSpace (sp31) :=
  propLogic41 _ _ _ Shared03.fact180 Shared00.fact1557 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact690 : PrespectralSpace (sp31) :=
  propLogic41 _ _ _ Shared03.fact1022 Shared00.fact1540 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact691 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic41 _ _ _ Shared03.fact163 Shared00.fact1537 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact692 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic38 _ _ _ Shared00.fact1558 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact693 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic37 _ _ _ Shared02.fact1316 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact694 : ¬(Finite (sp31)) :=
  propLogic37 _ _ _ Shared03.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact695 : Countable (sp31) :=
  propLogic41 _ _ _ Shared03.fact195 Shared00.fact1542 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact696 : FirstCountableTopology (sp31) :=
  propLogic41 _ _ _ Shared03.fact1027 Shared00.fact1547 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact697 : SecondCountableTopology (sp31) :=
  propLogic41 _ _ _ Shared03.fact1026 Shared00.fact1564 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact698 : ¬(BaireSpace (sp31)) :=
  propLogic38 _ _ _ Shared00.fact1529 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact699 : T0Space (sp31) :=
  propLogic41 _ _ _ Shared03.fact144 Shared00.fact1566 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact700 : TopologyByExample.TDSpace (sp69) :=
  propLogic83 _ _ _ Shared02.fact699 Shared03.fact738 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact701 : AlexandrovDiscrete (sp69) :=
  propLogic83 _ _ _ Shared03.fact182 Shared03.fact188 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact702 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic1 _ _ fact627 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition703 : Nonempty (sp45) := by
  have h1414 : Nonempty TopologyByExample.KhalimskyLine := condition464
  let : Nonempty TopologyByExample.KhalimskyLine := h1414
  have h1413 : Nonempty (sp45) := inferInstance
  exact h1413
private theorem fact704 : ¬(T1Space (sp18)) :=
  have _h1415 : Nonempty (sp45) := condition703
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact705 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1418 : Nonempty (sp45) := condition703
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact706 : ¬(T2Space (sp18)) :=
  have _h1421 : Nonempty (sp45) := condition703
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact707 : TopologyByExample.DSpace (sp18) :=
  propLogic0 _ _ fact631 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact708 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic1 _ _ fact632 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact709 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic1 _ _ fact633 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact710 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic1 _ _ fact634 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact711 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic1 _ _ fact635 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact712 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic1 _ _ fact636 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact713 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic1 _ _ fact637 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact714 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic0 _ _ fact638 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact715 : CompactSpace (sp18) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact716 : LocallyCompactSpace (sp18) :=
  propLogic0 _ _ fact640 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact717 : PrespectralSpace (sp18) :=
  propLogic0 _ _ fact641 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact718 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic0 _ _ fact642 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact719 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic1 _ _ fact643 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact720 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1450 : Nonempty (sp45) := condition703
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact721 : ¬(Finite (sp18)) :=
  propLogic1 _ _ fact645 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact722 : Countable (sp18) :=
  propLogic0 _ _ fact646 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact723 : FirstCountableTopology (sp18) :=
  propLogic0 _ _ fact647 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact724 : SecondCountableTopology (sp18) :=
  propLogic0 _ _ fact648 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact725 : ¬(BaireSpace (sp18)) :=
  propLogic1 _ _ fact649 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact726 : T0Space (sp18) :=
  propLogic0 _ _ fact650 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact727 : TopologyByExample.TDSpace (sp54) :=
  propLogic0 _ _ fact651 («conditional_rule.open-extension-t-d» (X := (sp78)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition728 : Nonempty (sp78) := by
  have h1468 : Nonempty TopologyByExample.KhalimskyLine := condition464
  let : Nonempty TopologyByExample.KhalimskyLine := h1468
  have h1467 : Nonempty (sp78) := inferInstance
  exact h1467
private theorem fact729 : ¬(T1Space (sp54)) :=
  have _h1469 : Nonempty (sp78) := condition728
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp78)))
private theorem fact730 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1472 : Nonempty (sp78) := condition728
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp78)))
private theorem fact731 : ¬(T2Space (sp54)) :=
  have _h1475 : Nonempty (sp78) := condition728
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp78)))
private theorem fact732 : TopologyByExample.DSpace (sp54) :=
  propLogic0 _ _ fact655 («conditional_rule.open-extension-d-space» (X := (sp78)))
private theorem fact733 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic1 _ _ fact656 («conditional_rule.open-extension-well-filtered» (X := (sp78)))
private theorem fact734 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic1 _ _ fact657 («conditional_rule.open-extension-sober» (X := (sp78)))
private theorem fact735 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic1 _ _ fact658 («conditional_rule.open-extension-alexandrov» (X := (sp78)))
private theorem fact736 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic1 _ _ fact659 («conditional_rule.open-extension-scott» (X := (sp78)))
private theorem fact737 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic1 _ _ fact660 («conditional_rule.open-extension-b-space» (X := (sp78)))
private theorem fact738 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic1 _ _ fact661 («conditional_rule.open-extension-c-space» (X := (sp78)))
private theorem fact739 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic0 _ _ fact662 («conditional_rule.open-extension-core-compact» (X := (sp78)))
private theorem fact740 : CompactSpace (sp54) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp78)))
private theorem fact741 : LocallyCompactSpace (sp54) :=
  propLogic0 _ _ fact664 («conditional_rule.open-extension-locally-compact» (X := (sp78)))
private theorem fact742 : PrespectralSpace (sp54) :=
  propLogic0 _ _ fact665 («conditional_rule.open-extension-compact-open-basis» (X := (sp78)))
private theorem fact743 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic0 _ _ fact666 («conditional_rule.open-extension-coherent» (X := (sp78)))
private theorem fact744 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic1 _ _ fact667 («conditional_rule.open-extension-noetherian» (X := (sp78)))
private theorem fact745 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1504 : Nonempty (sp78) := condition728
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp78)))
private theorem fact746 : ¬(Finite (sp54)) :=
  propLogic1 _ _ fact669 («conditional_rule.open-extension-finite» (X := (sp78)))
private theorem fact747 : Countable (sp54) :=
  propLogic0 _ _ fact670 («conditional_rule.open-extension-countable» (X := (sp78)))
private theorem fact748 : FirstCountableTopology (sp54) :=
  propLogic0 _ _ fact671 («conditional_rule.open-extension-first-countable» (X := (sp78)))
private theorem fact749 : SecondCountableTopology (sp54) :=
  propLogic0 _ _ fact672 («conditional_rule.open-extension-second-countable» (X := (sp78)))
private theorem fact750 : ¬(BaireSpace (sp54)) :=
  propLogic1 _ _ fact673 («conditional_rule.open-extension-baire» (X := (sp78)))
private theorem fact751 : T0Space (sp54) :=
  propLogic0 _ _ fact674 («conditional_rule.open-extension-t0» (X := (sp78)))
private theorem fact752 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic1 _ _ fact675 («conditional_rule.open-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition753 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1522 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition754 : Nonempty (sp31) := by
  have h1523 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  let : Nonempty TopologyByExample.NatTopScottSpace := h1523
  have h1521 : Nonempty (sp31) := inferInstance
  exact h1521
private theorem fact755 : ¬(T1Space (sp10)) :=
  have _h1524 : Nonempty (sp31) := condition754
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp31)))
private theorem fact756 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1527 : Nonempty (sp31) := condition754
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp31)))
private theorem fact757 : ¬(T2Space (sp10)) :=
  have _h1530 : Nonempty (sp31) := condition754
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp31)))
private theorem fact758 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic1 _ _ fact679 («conditional_rule.open-extension-d-space» (X := (sp31)))
private theorem fact759 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic1 _ _ fact680 («conditional_rule.open-extension-well-filtered» (X := (sp31)))
private theorem fact760 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic1 _ _ fact681 («conditional_rule.open-extension-sober» (X := (sp31)))
private theorem fact761 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic1 _ _ fact682 («conditional_rule.open-extension-alexandrov» (X := (sp31)))
private theorem fact762 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic0 _ _ fact683 («conditional_rule.open-extension-scott» (X := (sp31)))
private theorem fact763 : TopologyByExample.BSpace (sp10) :=
  propLogic0 _ _ fact685 («conditional_rule.open-extension-b-space» (X := (sp31)))
private theorem fact764 : TopologyByExample.CSpace (sp10) :=
  propLogic0 _ _ fact686 («conditional_rule.open-extension-c-space» (X := (sp31)))
private theorem fact765 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic0 _ _ fact687 («conditional_rule.open-extension-core-compact» (X := (sp31)))
private theorem fact766 : CompactSpace (sp10) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp31)))
private theorem fact767 : LocallyCompactSpace (sp10) :=
  propLogic0 _ _ fact689 («conditional_rule.open-extension-locally-compact» (X := (sp31)))
private theorem fact768 : PrespectralSpace (sp10) :=
  propLogic0 _ _ fact690 («conditional_rule.open-extension-compact-open-basis» (X := (sp31)))
private theorem fact769 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic0 _ _ fact691 («conditional_rule.open-extension-coherent» (X := (sp31)))
private theorem fact770 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic1 _ _ fact692 («conditional_rule.open-extension-noetherian» (X := (sp31)))
private theorem fact771 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1559 : Nonempty (sp31) := condition754
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact772 : ¬(Finite (sp10)) :=
  propLogic1 _ _ fact694 («conditional_rule.open-extension-finite» (X := (sp31)))
private theorem fact773 : Countable (sp10) :=
  propLogic0 _ _ fact695 («conditional_rule.open-extension-countable» (X := (sp31)))
private theorem fact774 : FirstCountableTopology (sp10) :=
  propLogic0 _ _ fact696 («conditional_rule.open-extension-first-countable» (X := (sp31)))
private theorem fact775 : SecondCountableTopology (sp10) :=
  propLogic0 _ _ fact697 («conditional_rule.open-extension-second-countable» (X := (sp31)))
private theorem fact776 : ¬(BaireSpace (sp10)) :=
  propLogic1 _ _ fact698 («conditional_rule.open-extension-baire» (X := (sp31)))
private theorem fact777 : T0Space (sp10) :=
  propLogic0 _ _ fact699 («conditional_rule.open-extension-t0» (X := (sp31)))
private theorem fact778 : TopologyByExample.TDSpace (sp36) :=
  propLogic0 _ _ fact700 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition779 : Nonempty (sp69) := by
  have h1577 : Nonempty TopologyByExample.KhalimskyLine := condition464
  let : Nonempty TopologyByExample.KhalimskyLine := h1577
  have h1576 : Nonempty (sp69) := inferInstance
  exact h1576
private theorem fact780 : ¬(T1Space (sp36)) :=
  have _h1578 : Nonempty (sp69) := condition779
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact781 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h1581 : Nonempty (sp69) := condition779
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact782 : ¬(T2Space (sp36)) :=
  have _h1584 : Nonempty (sp69) := condition779
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact783 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic1 _ _ Shared00.fact1543 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact784 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic1 _ _ Shared00.fact1570 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact785 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic1 _ _ Shared00.fact1565 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact786 : AlexandrovDiscrete (sp36) :=
  propLogic0 _ _ fact701 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact787 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic0 _ _ Shared00.fact1562 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact788 : TopologyByExample.BSpace (sp36) :=
  propLogic0 _ _ fact684 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact789 : TopologyByExample.CSpace (sp36) :=
  propLogic0 _ _ Shared00.fact1534 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact790 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic0 _ _ Shared00.fact1541 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact791 : CompactSpace (sp36) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact792 : LocallyCompactSpace (sp36) :=
  propLogic0 _ _ Shared00.fact1557 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact793 : PrespectralSpace (sp36) :=
  propLogic0 _ _ Shared00.fact1540 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact794 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic0 _ _ Shared00.fact1537 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact795 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic1 _ _ Shared00.fact1558 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact796 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h1613 : Nonempty (sp69) := condition779
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact797 : ¬(Finite (sp36)) :=
  propLogic1 _ _ Shared00.fact1545 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact798 : Countable (sp36) :=
  propLogic0 _ _ Shared00.fact1542 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact799 : FirstCountableTopology (sp36) :=
  propLogic0 _ _ Shared00.fact1547 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact800 : SecondCountableTopology (sp36) :=
  propLogic0 _ _ Shared00.fact1564 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact801 : ¬(BaireSpace (sp36)) :=
  propLogic1 _ _ Shared00.fact1529 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact802 : T0Space (sp36) :=
  propLogic0 _ _ Shared00.fact1566 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact803 : TopologyByExample.TDSpace (sp5) :=
  propLogic0 _ _ Shared02.fact1453 («conditional_rule.closed-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition804 : Nonempty (sp80) := by
  have h1631 : Nonempty (sp80) := inferInstance
  exact h1631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition805 : Nonempty (sp25) := by
  have h1632 : Nonempty (sp80) := condition804
  let : Nonempty (sp80) := h1632
  have h1630 : Nonempty (sp25) := inferInstance
  exact h1630
private theorem fact806 : ¬(T1Space (sp5)) :=
  have _h1633 : Nonempty (sp25) := condition805
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact807 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1636 : Nonempty (sp25) := condition805
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact808 : ¬(T2Space (sp5)) :=
  have _h1639 : Nonempty (sp25) := condition805
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact809 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic1 _ _ Shared02.fact1448 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact810 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic1 _ _ fact30 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact811 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic1 _ _ fact31 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact812 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic5 _ _ fact34 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact813 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic27 _ _ _ fact36 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact814 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic1 _ _ fact47 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact815 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic1 _ _ fact49 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact816 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic0 _ _ Shared02.fact1446 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact817 : ¬(CompactSpace (sp5)) :=
  propLogic1 _ _ fact50 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact818 : LocallyCompactSpace (sp5) :=
  propLogic0 _ _ fact54 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact819 : ¬(PrespectralSpace (sp5)) :=
  propLogic1 _ _ fact55 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact820 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic1 _ _ fact56 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact821 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic1 _ _ fact61 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact822 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1668 : Nonempty (sp25) := condition805
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact823 : ¬(Finite (sp5)) :=
  propLogic1 _ _ fact65 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact824 : ¬(Countable (sp5)) :=
  propLogic1 _ _ fact70 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact825 : ¬(FirstCountableTopology (sp5)) :=
  propLogic1 _ _ fact75 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact826 : ¬(SecondCountableTopology (sp5)) :=
  propLogic1 _ _ fact78 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact827 : BaireSpace (sp5) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact828 : T0Space (sp5) :=
  propLogic0 _ _ Shared02.fact1457 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact829 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp20)) :=
  propLogic0 _ _ fact87 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition830 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1686 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1686
private theorem fact831 : ¬(TopologyByExample.TDSpace (sp62)) :=
  have _h1685 : Nonempty (sp81) := condition24
  have _h1687 : Nonempty TopologyByExample.SpecRealSpace := condition830
  propLogic24 _ _ _ Shared03.fact1124 («conditional_rule.product-t-d» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact832 : ¬(T1Space (sp62)) :=
  have _h1690 : Nonempty (sp81) := condition24
  have _h1691 : Nonempty TopologyByExample.SpecRealSpace := condition830
  propLogic24 _ _ _ Shared03.fact1849 («conditional_rule.product-t1» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact833 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1694 : Nonempty (sp81) := condition24
  have _h1695 : Nonempty TopologyByExample.SpecRealSpace := condition830
  propLogic65 _ _ _ Shared02.fact705 («conditional_rule.product-kc-space-factors» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact834 : ¬(T2Space (sp62)) :=
  have _h1698 : Nonempty (sp81) := condition24
  have _h1699 : Nonempty TopologyByExample.SpecRealSpace := condition830
  propLogic20 _ _ _ Shared02.fact707 («conditional_rule.product-t2» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact835 : TopologyByExample.DSpace (sp62) :=
  propLogic23 _ _ _ Shared03.fact1237 Shared03.fact1839 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact836 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic23 _ _ _ Shared02.fact708 Shared03.fact1105 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact837 : TopologyByExample.SoberSpace (sp62) :=
  propLogic23 _ _ _ Shared02.fact706 Shared03.fact1104 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact838 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h1708 : Nonempty (sp81) := condition24
  have _h1709 : Nonempty TopologyByExample.SpecRealSpace := condition830
  propLogic20 _ _ _ Shared02.fact297 («conditional_rule.product-alexandrov» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact839 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h1712 : Nonempty (sp81) := condition24
  have _h1713 : Nonempty TopologyByExample.SpecRealSpace := condition830
  propLogic26 _ _ _ _ _ Shared02.fact362 («conditional_rule.product-scott-transfers» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact840 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h1716 : Nonempty (sp81) := condition24
  have _h1717 : Nonempty TopologyByExample.SpecRealSpace := condition830
  propLogic20 _ _ _ Shared02.fact296 («conditional_rule.product-b-space» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact841 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h1720 : Nonempty (sp81) := condition24
  have _h1721 : Nonempty TopologyByExample.SpecRealSpace := condition830
  propLogic20 _ _ _ Shared02.fact305 («conditional_rule.product-c-space» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact842 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic23 _ _ _ Shared03.fact1229 Shared03.fact1113 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact843 : ¬(CompactSpace (sp62)) :=
  have _h1726 : Nonempty (sp81) := condition24
  have _h1727 : Nonempty TopologyByExample.SpecRealSpace := condition830
  propLogic20 _ _ _ Shared03.fact1224 («conditional_rule.product-compact» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact844 : LocallyCompactSpace (sp62) :=
  propLogic23 _ _ _ Shared03.fact1228 Shared03.fact1103 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact845 : ¬(PrespectralSpace (sp62)) :=
  have _h1732 : Nonempty (sp81) := condition24
  have _h1733 : Nonempty TopologyByExample.SpecRealSpace := condition830
  propLogic20 _ _ _ Shared03.fact1226 («conditional_rule.product-compact-open-basis» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact846 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h1736 : Nonempty (sp81) := condition24
  have _h1737 : Nonempty TopologyByExample.SpecRealSpace := condition830
  propLogic22 _ _ _ _ _ Shared03.fact1220 («conditional_rule.product-coherent-transfers» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact847 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h1740 : Nonempty (sp81) := condition24
  have _h1741 : Nonempty TopologyByExample.SpecRealSpace := condition830
  propLogic20 _ _ _ Shared03.fact1241 («conditional_rule.product-noetherian» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact848 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h1744 : Nonempty (sp81) := condition24
  have _h1745 : Nonempty TopologyByExample.SpecRealSpace := condition830
  propLogic20 _ _ _ Shared02.fact709 («conditional_rule.product-zero-dimensional» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact849 : ¬(Finite (sp62)) :=
  have _h1748 : Nonempty (sp81) := condition24
  have _h1749 : Nonempty TopologyByExample.SpecRealSpace := condition830
  propLogic20 _ _ _ Shared02.fact345 («conditional_rule.product-finite» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact850 : ¬(Countable (sp62)) :=
  have _h1752 : Nonempty (sp81) := condition24
  have _h1753 : Nonempty TopologyByExample.SpecRealSpace := condition830
  propLogic20 _ _ _ Shared03.fact1234 («conditional_rule.product-countable» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact851 : ¬(FirstCountableTopology (sp62)) :=
  have _h1756 : Nonempty (sp81) := condition24
  propLogic42 _ _ Shared03.fact1094 («conditional_rule.product-first-countable-second-factor» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact852 : ¬(SecondCountableTopology (sp62)) :=
  have _h1759 : Nonempty (sp81) := condition24
  propLogic42 _ _ Shared02.fact1112 («conditional_rule.product-second-countable-second-factor» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact853 : BaireSpace (sp62) :=
  have _h1762 : Nonempty (sp81) := condition24
  have _h1763 : Nonempty TopologyByExample.SpecRealSpace := condition830
  propLogic67 _ _ _ _ _ _ _ Shared02.fact704 Shared03.fact1103 Shared03.fact1105 («conditional_rule.product-baire-transfers» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact854 : T0Space (sp62) :=
  propLogic23 _ _ _ Shared03.fact1246 Shared03.fact1126 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp81)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact855 : TopologyByExample.TDSpace (sp55) :=
  propLogic23 _ _ _ Shared02.fact1451 Shared02.fact1076 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition856 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1771 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1771
private theorem fact857 : ¬(T1Space (sp55)) :=
  have _h1770 : Nonempty (sp80) := condition804
  have _h1772 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic24 _ _ _ Shared02.fact1079 («conditional_rule.product-t1» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact858 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1775 : Nonempty (sp80) := condition804
  have _h1776 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic69 _ _ _ Shared00.fact741 («conditional_rule.product-kc-space-factors» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact859 : ¬(T2Space (sp55)) :=
  have _h1779 : Nonempty (sp80) := condition804
  have _h1780 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic24 _ _ _ Shared00.fact747 («conditional_rule.product-t2» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact860 : TopologyByExample.DSpace (sp80) :=
  propLogic4 _ _ Shared02.fact1450 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp80)))
private theorem fact861 : TopologyByExample.DSpace (sp55) :=
  propLogic23 _ _ _ fact860 Shared03.fact1064 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact862 : TopologyByExample.WellFilteredSpace (sp80) :=
  propLogic79 _ _ _ _ _ _ _ _ _ _ Shared03.fact918 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact863 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic23 _ _ _ fact862 Shared03.fact1066 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact864 : TopologyByExample.SoberSpace (sp55) :=
  propLogic23 _ _ _ fact51 Shared03.fact1065 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact865 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h1793 : Nonempty (sp80) := condition804
  have _h1794 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ fact33 («conditional_rule.product-alexandrov» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact866 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h1797 : Nonempty (sp80) := condition804
  have _h1798 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic26 _ _ _ _ _ fact35 («conditional_rule.product-scott-transfers» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact867 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h1801 : Nonempty (sp80) := condition804
  have _h1802 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ fact46 («conditional_rule.product-b-space» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact868 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h1805 : Nonempty (sp80) := condition804
  have _h1806 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ fact48 («conditional_rule.product-c-space» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact869 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic23 _ _ _ Shared02.fact1444 Shared03.fact1074 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact870 : CompactSpace (sp80) :=
  propLogic7 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact871 : CompactSpace (sp55) :=
  propLogic23 _ _ _ fact870 Shared03.fact1072 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact872 : LocallyCompactSpace (sp55) :=
  propLogic23 _ _ _ fact52 Shared03.fact1061 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact873 : ¬(PrespectralSpace (sp55)) :=
  have _h1817 : Nonempty (sp80) := condition804
  have _h1818 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ fact45 («conditional_rule.product-compact-open-basis» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact874 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h1821 : Nonempty (sp80) := condition804
  have _h1822 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic39 _ _ _ _ _ Shared03.fact1070 («conditional_rule.product-coherent-transfers» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact875 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h1825 : Nonempty (sp80) := condition804
  have _h1826 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ fact60 («conditional_rule.product-noetherian» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact876 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1829 : Nonempty (sp80) := condition804
  have _h1830 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ fact44 («conditional_rule.product-zero-dimensional» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact877 : ¬(Finite (sp55)) :=
  have _h1833 : Nonempty (sp80) := condition804
  have _h1834 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ fact64 («conditional_rule.product-finite» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact878 : ¬(Countable (sp55)) :=
  have _h1837 : Nonempty (sp80) := condition804
  have _h1838 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ fact69 («conditional_rule.product-countable» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact879 : ¬(FirstCountableTopology (sp55)) :=
  have _h1841 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic42 _ _ fact74 («conditional_rule.product-first-countable-first-factor» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact880 : ¬(SecondCountableTopology (sp55)) :=
  have _h1844 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic42 _ _ fact77 («conditional_rule.product-second-countable-first-factor» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact881 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic23 _ _ _ Shared03.fact913 Shared03.fact914 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact882 : BaireSpace (sp80) :=
  propLogic88 _ _ fact881 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact883 : BaireSpace (sp55) :=
  have _h1851 : Nonempty (sp80) := condition804
  have _h1852 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic67 _ _ _ _ _ _ _ fact882 Shared03.fact1061 Shared03.fact1066 («conditional_rule.product-baire-transfers» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact884 : T0Space (sp55) :=
  propLogic23 _ _ _ Shared02.fact1455 Shared03.fact1088 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact885 : TopologyByExample.TDSpace (sp67) :=
  propLogic0 _ _ Shared02.fact1451 («conditional_rule.open-extension-t-d» (X := (sp80)))
private theorem fact886 : ¬(T1Space (sp67)) :=
  have _h1859 : Nonempty (sp80) := condition804
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp80)))
private theorem fact887 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h1862 : Nonempty (sp80) := condition804
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp80)))
private theorem fact888 : ¬(T2Space (sp67)) :=
  have _h1865 : Nonempty (sp80) := condition804
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp80)))
private theorem fact889 : TopologyByExample.DSpace (sp67) :=
  propLogic0 _ _ fact860 («conditional_rule.open-extension-d-space» (X := (sp80)))
private theorem fact890 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic0 _ _ fact862 («conditional_rule.open-extension-well-filtered» (X := (sp80)))
private theorem fact891 : TopologyByExample.SoberSpace (sp67) :=
  propLogic0 _ _ fact51 («conditional_rule.open-extension-sober» (X := (sp80)))
private theorem fact892 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic1 _ _ fact33 («conditional_rule.open-extension-alexandrov» (X := (sp80)))
private theorem fact893 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic1 _ _ fact35 («conditional_rule.open-extension-scott» (X := (sp80)))
private theorem fact894 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic1 _ _ fact46 («conditional_rule.open-extension-b-space» (X := (sp80)))
private theorem fact895 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic1 _ _ fact48 («conditional_rule.open-extension-c-space» (X := (sp80)))
private theorem fact896 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic0 _ _ Shared02.fact1444 («conditional_rule.open-extension-core-compact» (X := (sp80)))
private theorem fact897 : CompactSpace (sp67) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp80)))
private theorem fact898 : LocallyCompactSpace (sp67) :=
  propLogic0 _ _ fact52 («conditional_rule.open-extension-locally-compact» (X := (sp80)))
private theorem fact899 : ¬(PrespectralSpace (sp67)) :=
  propLogic1 _ _ fact45 («conditional_rule.open-extension-compact-open-basis» (X := (sp80)))
private theorem fact900 : TopologyByExample.CoherentSpace (sp80) :=
  propLogic97 _ _ _ _ _ _ _ _ _ _ Shared03.fact918 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact901 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic0 _ _ fact900 («conditional_rule.open-extension-coherent» (X := (sp80)))
private theorem fact902 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic1 _ _ fact60 («conditional_rule.open-extension-noetherian» (X := (sp80)))
private theorem fact903 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h1896 : Nonempty (sp80) := condition804
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp80)))
private theorem fact904 : ¬(Finite (sp67)) :=
  propLogic1 _ _ fact64 («conditional_rule.open-extension-finite» (X := (sp80)))
private theorem fact905 : ¬(Countable (sp67)) :=
  propLogic1 _ _ fact69 («conditional_rule.open-extension-countable» (X := (sp80)))
private theorem fact906 : ¬(FirstCountableTopology (sp67)) :=
  propLogic1 _ _ fact74 («conditional_rule.open-extension-first-countable» (X := (sp80)))
private theorem fact907 : ¬(SecondCountableTopology (sp67)) :=
  propLogic1 _ _ fact77 («conditional_rule.open-extension-second-countable» (X := (sp80)))
private theorem fact908 : BaireSpace (sp67) :=
  propLogic0 _ _ fact882 («conditional_rule.open-extension-baire» (X := (sp80)))
private theorem fact909 : T0Space (sp67) :=
  propLogic0 _ _ Shared02.fact1455 («conditional_rule.open-extension-t0» (X := (sp80)))
private theorem fact910 : T2Space (sp80) :=
  propLogic147 _ _ _ Shared03.fact918 Shared03.fact914 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact911 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic1 _ _ fact136 («conditional_rule.closed-extension-t-d» (X := (sp30)))
private theorem fact912 : ¬(T1Space (sp8)) :=
  have _h1915 : Nonempty (sp30) := condition226
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact913 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h1918 : Nonempty (sp30) := condition226
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact914 : ¬(T2Space (sp8)) :=
  have _h1921 : Nonempty (sp30) := condition226
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact915 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic1 _ _ fact140 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact916 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic1 _ _ fact141 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact917 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic1 _ _ fact142 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact918 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic5 _ _ fact143 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact919 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic27 _ _ _ fact144 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact920 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic1 _ _ fact145 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact921 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic1 _ _ fact146 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact922 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic0 _ _ fact147 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact923 : ¬(CompactSpace (sp8)) :=
  propLogic1 _ _ fact148 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact924 : LocallyCompactSpace (sp8) :=
  propLogic0 _ _ fact149 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact925 : ¬(PrespectralSpace (sp8)) :=
  propLogic1 _ _ fact150 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact926 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic1 _ _ fact151 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact927 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic1 _ _ fact152 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact928 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1950 : Nonempty (sp30) := condition226
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact929 : ¬(Finite (sp8)) :=
  propLogic1 _ _ fact154 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact930 : ¬(Countable (sp8)) :=
  propLogic1 _ _ fact155 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact931 : FirstCountableTopology (sp8) :=
  propLogic0 _ _ fact156 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact932 : ¬(SecondCountableTopology (sp8)) :=
  propLogic1 _ _ fact157 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact933 : BaireSpace (sp8) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact934 : T0Space (sp8) :=
  propLogic0 _ _ fact159 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact935 : TopologyByExample.TDSpace (sp17) :=
  propLogic0 _ _ fact200 («conditional_rule.closed-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition936 : Nonempty (sp47) := by
  have h1968 : Nonempty TopologyByExample.LongRay := condition225
  let : Nonempty TopologyByExample.LongRay := h1968
  have h1967 : Nonempty (sp47) := inferInstance
  exact h1967
private theorem fact937 : ¬(T1Space (sp17)) :=
  have _h1969 : Nonempty (sp47) := condition936
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact938 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h1972 : Nonempty (sp47) := condition936
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact939 : ¬(T2Space (sp17)) :=
  have _h1975 : Nonempty (sp47) := condition936
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact940 : TopologyByExample.DSpace (sp17) :=
  propLogic0 _ _ fact204 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact941 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic1 _ _ fact205 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact942 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic1 _ _ fact206 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact943 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic5 _ _ fact207 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact944 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic27 _ _ _ fact208 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact945 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic1 _ _ fact209 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact946 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic1 _ _ fact210 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact947 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic0 _ _ fact211 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact948 : ¬(CompactSpace (sp17)) :=
  propLogic1 _ _ fact212 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact949 : LocallyCompactSpace (sp17) :=
  propLogic0 _ _ fact213 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact950 : ¬(PrespectralSpace (sp17)) :=
  propLogic1 _ _ fact214 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact951 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic1 _ _ fact215 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact952 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic1 _ _ fact216 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact953 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2004 : Nonempty (sp47) := condition936
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact954 : ¬(Finite (sp17)) :=
  propLogic1 _ _ fact218 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact955 : ¬(Countable (sp17)) :=
  propLogic1 _ _ fact219 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact956 : FirstCountableTopology (sp17) :=
  propLogic0 _ _ fact220 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact957 : ¬(SecondCountableTopology (sp17)) :=
  propLogic1 _ _ fact221 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact958 : BaireSpace (sp17) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact959 : T0Space (sp17) :=
  propLogic0 _ _ fact223 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact960 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic34 _ _ _ Shared02.fact1307 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact961 : ¬(T1Space (sp41)) :=
  propLogic34 _ _ _ Shared02.fact1310 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact962 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic34 _ _ _ Shared02.fact1300 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact963 : ¬(T2Space (sp41)) :=
  propLogic34 _ _ _ Shared02.fact1312 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact964 : TopologyByExample.DSpace (sp41) :=
  propLogic40 _ _ _ Shared03.fact699 Shared02.fact1295 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact965 : TopologyByExample.WellFilteredSpace TopologyByExample.LongRay :=
  propLogic10 _ _ Shared03.fact676 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact966 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic40 _ _ _ fact965 Shared02.fact1314 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact967 : TopologyByExample.SoberSpace TopologyByExample.LongRay :=
  propLogic4 _ _ Shared03.fact670 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.LongRay)))
private theorem fact968 : TopologyByExample.SoberSpace (sp41) :=
  propLogic40 _ _ _ fact967 Shared02.fact1306 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact969 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic31 _ _ _ Shared03.fact675 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact970 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic31 _ _ _ Shared03.fact703 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact971 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic31 _ _ _ Shared03.fact682 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact972 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic31 _ _ _ Shared03.fact690 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact973 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic40 _ _ _ Shared03.fact695 Shared02.fact1293 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact974 : ¬(CompactSpace (sp41)) :=
  propLogic31 _ _ _ Shared03.fact692 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact975 : LocallyCompactSpace (sp41) :=
  propLogic40 _ _ _ Shared03.fact694 Shared02.fact1301 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact976 : ¬(PrespectralSpace (sp41)) :=
  propLogic31 _ _ _ Shared03.fact681 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact977 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic34 _ _ _ Shared02.fact1288 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact978 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic31 _ _ _ Shared03.fact702 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact979 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic31 _ _ _ Shared03.fact680 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact980 : ¬(Finite (sp41)) :=
  propLogic31 _ _ _ Shared03.fact700 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact981 : ¬(Countable (sp41)) :=
  propLogic31 _ _ _ Shared03.fact698 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact982 : FirstCountableTopology (sp41) :=
  propLogic40 _ _ _ Shared03.fact701 Shared02.fact1298 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact983 : ¬(SecondCountableTopology (sp41)) :=
  propLogic31 _ _ _ Shared03.fact704 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact984 : BaireSpace (sp41) :=
  propLogic40 _ _ _ Shared03.fact688 Shared02.fact1286 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact985 : T0Space (sp41) :=
  propLogic40 _ _ _ Shared03.fact705 Shared02.fact1308 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact986 : TopologyByExample.TDSpace (sp63) :=
  propLogic23 _ _ _ Shared03.fact689 Shared02.fact1076 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact987 : ¬(T1Space (sp63)) :=
  have _h2073 : Nonempty TopologyByExample.LongRay := condition225
  have _h2074 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic24 _ _ _ Shared02.fact1079 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact988 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2077 : Nonempty TopologyByExample.LongRay := condition225
  have _h2078 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic69 _ _ _ Shared00.fact741 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact989 : ¬(T2Space (sp63)) :=
  have _h2081 : Nonempty TopologyByExample.LongRay := condition225
  have _h2082 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic24 _ _ _ Shared00.fact747 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact990 : TopologyByExample.DSpace (sp63) :=
  propLogic23 _ _ _ Shared03.fact699 Shared03.fact1064 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact991 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic23 _ _ _ fact965 Shared03.fact1066 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact992 : TopologyByExample.SoberSpace (sp63) :=
  propLogic23 _ _ _ fact967 Shared03.fact1065 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact993 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h2091 : Nonempty TopologyByExample.LongRay := condition225
  have _h2092 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ Shared03.fact675 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact994 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h2095 : Nonempty TopologyByExample.LongRay := condition225
  have _h2096 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic26 _ _ _ _ _ Shared03.fact703 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact995 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h2099 : Nonempty TopologyByExample.LongRay := condition225
  have _h2100 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ Shared03.fact682 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact996 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h2103 : Nonempty TopologyByExample.LongRay := condition225
  have _h2104 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ Shared03.fact690 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact997 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic23 _ _ _ Shared03.fact695 Shared03.fact1074 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact998 : ¬(CompactSpace (sp63)) :=
  have _h2109 : Nonempty TopologyByExample.LongRay := condition225
  have _h2110 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ Shared03.fact692 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact999 : LocallyCompactSpace (sp63) :=
  propLogic23 _ _ _ Shared03.fact694 Shared03.fact1061 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1000 : ¬(PrespectralSpace (sp63)) :=
  have _h2115 : Nonempty TopologyByExample.LongRay := condition225
  have _h2116 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ Shared03.fact681 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1001 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h2119 : Nonempty TopologyByExample.LongRay := condition225
  have _h2120 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic39 _ _ _ _ _ Shared03.fact1070 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1002 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h2123 : Nonempty TopologyByExample.LongRay := condition225
  have _h2124 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ Shared03.fact702 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1003 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2127 : Nonempty TopologyByExample.LongRay := condition225
  have _h2128 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ Shared03.fact680 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1004 : ¬(Finite (sp63)) :=
  have _h2131 : Nonempty TopologyByExample.LongRay := condition225
  have _h2132 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ Shared03.fact700 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1005 : ¬(Countable (sp63)) :=
  have _h2135 : Nonempty TopologyByExample.LongRay := condition225
  have _h2136 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic20 _ _ _ Shared03.fact698 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1006 : FirstCountableTopology (sp63) :=
  propLogic23 _ _ _ Shared03.fact701 Shared03.fact1079 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1007 : ¬(SecondCountableTopology (sp63)) :=
  have _h2141 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic42 _ _ Shared03.fact704 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1008 : BaireSpace (sp63) :=
  have _h2144 : Nonempty TopologyByExample.LongRay := condition225
  have _h2145 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition856
  propLogic67 _ _ _ _ _ _ _ Shared03.fact688 Shared03.fact1061 Shared03.fact1066 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1009 : T0Space (sp63) :=
  propLogic23 _ _ _ Shared03.fact705 Shared03.fact1088 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1010 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic44 _ _ fact224 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact1011 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic44 _ _ fact230 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1012 : ¬(T1Space (sp1)) :=
  propLogic12 _ _ fact1011 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1013 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic44 _ _ fact241 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1014 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic12 _ _ fact1013 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1015 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp9)))
private theorem fact1016 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have _h2164 : Nonempty (sp30) := condition226
  propLogic25 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp30)))
private theorem fact1017 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic42 _ _ fact1016 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp9)))
private theorem fact1018 : ¬(T2Space (sp1)) :=
  propLogic19 _ _ _ fact1015 fact1017 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1019 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic44 _ _ fact231 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1020 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic44 _ _ fact232 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1021 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic42 _ _ fact233 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1022 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic130 _ _ _ fact234 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1023 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic44 _ _ fact235 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1024 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic44 _ _ fact236 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1025 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic45 _ _ fact237 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1026 : CompactSpace (sp1) :=
  propLogic45 _ _ fact238 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1027 : LocallyCompactSpace (sp1) :=
  propLogic45 _ _ fact239 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1028 : ¬(PrespectralSpace (sp1)) :=
  propLogic44 _ _ fact240 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1029 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic44 _ _ fact242 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1030 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic19 _ _ _ fact1027 fact1028 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp1)))
private theorem fact1031 : ¬(Finite (sp1)) :=
  propLogic44 _ _ fact244 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1032 : ¬(Countable (sp1)) :=
  propLogic44 _ _ fact245 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1033 : FirstCountableTopology (sp1) :=
  propLogic45 _ _ fact246 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1034 : ¬(SecondCountableTopology (sp1)) :=
  propLogic44 _ _ fact247 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1035 : BaireSpace (sp1) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1036 : T0Space (sp1) :=
  propLogic45 _ _ fact249 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1037 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic1 _ _ fact250 («conditional_rule.closed-extension-t-d» (X := (sp73)))
private theorem fact1038 : ¬(T1Space (sp42)) :=
  have _h2207 : Nonempty (sp73) := condition347
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp73)))
private theorem fact1039 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h2210 : Nonempty (sp73) := condition347
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp73)))
private theorem fact1040 : ¬(T2Space (sp42)) :=
  have _h2213 : Nonempty (sp73) := condition347
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp73)))
private theorem fact1041 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic1 _ _ fact254 («conditional_rule.closed-extension-d-space» (X := (sp73)))
private theorem fact1042 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic1 _ _ fact255 («conditional_rule.closed-extension-well-filtered» (X := (sp73)))
private theorem fact1043 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic1 _ _ fact256 («conditional_rule.closed-extension-sober» (X := (sp73)))
private theorem fact1044 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic5 _ _ fact257 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp73)))
private theorem fact1045 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic27 _ _ _ fact258 («conditional_rule.closed-extension-scott» (X := (sp73)))
private theorem fact1046 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic1 _ _ fact259 («conditional_rule.closed-extension-b-space» (X := (sp73)))
private theorem fact1047 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic1 _ _ fact260 («conditional_rule.closed-extension-c-space» (X := (sp73)))
private theorem fact1048 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic0 _ _ fact261 («conditional_rule.closed-extension-core-compact» (X := (sp73)))
private theorem fact1049 : ¬(CompactSpace (sp42)) :=
  propLogic1 _ _ fact262 («conditional_rule.closed-extension-compact» (X := (sp73)))
private theorem fact1050 : LocallyCompactSpace (sp42) :=
  propLogic0 _ _ fact263 («conditional_rule.closed-extension-locally-compact» (X := (sp73)))
private theorem fact1051 : ¬(PrespectralSpace (sp42)) :=
  propLogic1 _ _ fact264 («conditional_rule.closed-extension-compact-open-basis» (X := (sp73)))
private theorem fact1052 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic0 _ _ fact265 («conditional_rule.closed-extension-coherent» (X := (sp73)))
private theorem fact1053 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic1 _ _ fact266 («conditional_rule.closed-extension-noetherian» (X := (sp73)))
private theorem fact1054 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h2242 : Nonempty (sp73) := condition347
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact1055 : ¬(Finite (sp42)) :=
  propLogic1 _ _ fact268 («conditional_rule.closed-extension-finite» (X := (sp73)))
private theorem fact1056 : ¬(Countable (sp42)) :=
  propLogic1 _ _ fact269 («conditional_rule.closed-extension-countable» (X := (sp73)))
private theorem fact1057 : FirstCountableTopology (sp42) :=
  propLogic0 _ _ fact270 («conditional_rule.closed-extension-first-countable» (X := (sp73)))
private theorem fact1058 : ¬(SecondCountableTopology (sp42)) :=
  propLogic1 _ _ fact271 («conditional_rule.closed-extension-second-countable» (X := (sp73)))
private theorem fact1059 : BaireSpace (sp42) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp73)))
private theorem fact1060 : T0Space (sp42) :=
  propLogic0 _ _ fact273 («conditional_rule.closed-extension-t0» (X := (sp73)))
private theorem fact1061 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic1 _ _ fact274 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1062 : Nonempty (sp52) := by
  have h2260 : Nonempty TopologyByExample.LongRay := condition225
  let : Nonempty TopologyByExample.LongRay := h2260
  have h2259 : Nonempty (sp52) := inferInstance
  exact h2259
private theorem fact1063 : ¬(T1Space (sp22)) :=
  have _h2261 : Nonempty (sp52) := condition1062
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1064 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2264 : Nonempty (sp52) := condition1062
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1065 : ¬(T2Space (sp22)) :=
  have _h2267 : Nonempty (sp52) := condition1062
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1066 : TopologyByExample.DSpace (sp22) :=
  propLogic0 _ _ fact278 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1067 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic1 _ _ fact279 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1068 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic1 _ _ fact280 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1069 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic5 _ _ fact281 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1070 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic27 _ _ _ fact282 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1071 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic1 _ _ fact283 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1072 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic1 _ _ fact284 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1073 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic0 _ _ fact285 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1074 : ¬(CompactSpace (sp22)) :=
  propLogic1 _ _ fact286 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1075 : LocallyCompactSpace (sp22) :=
  propLogic0 _ _ fact287 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1076 : ¬(PrespectralSpace (sp22)) :=
  propLogic1 _ _ fact288 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1077 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic0 _ _ fact289 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1078 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic1 _ _ fact290 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1079 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2296 : Nonempty (sp52) := condition1062
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1080 : ¬(Finite (sp22)) :=
  propLogic1 _ _ fact292 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1081 : ¬(Countable (sp22)) :=
  propLogic1 _ _ fact293 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1082 : FirstCountableTopology (sp22) :=
  propLogic0 _ _ fact294 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1083 : ¬(SecondCountableTopology (sp22)) :=
  propLogic1 _ _ fact295 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1084 : BaireSpace (sp22) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1085 : T0Space (sp22) :=
  propLogic0 _ _ fact297 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1086 : TopologyByExample.TDSpace (sp56) :=
  propLogic0 _ _ fact322 («conditional_rule.closed-extension-t-d» (X := (sp79)))
private theorem fact1087 : ¬(T1Space (sp56)) :=
  have _h2313 : Nonempty (sp79) := condition372
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp79)))
private theorem fact1088 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2316 : Nonempty (sp79) := condition372
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp79)))
private theorem fact1089 : ¬(T2Space (sp56)) :=
  have _h2319 : Nonempty (sp79) := condition372
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp79)))
private theorem fact1090 : TopologyByExample.DSpace (sp56) :=
  propLogic0 _ _ fact326 («conditional_rule.closed-extension-d-space» (X := (sp79)))
private theorem fact1091 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic1 _ _ fact327 («conditional_rule.closed-extension-well-filtered» (X := (sp79)))
private theorem fact1092 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic1 _ _ fact328 («conditional_rule.closed-extension-sober» (X := (sp79)))
private theorem fact1093 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic5 _ _ fact329 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp79)))
private theorem fact1094 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic27 _ _ _ fact330 («conditional_rule.closed-extension-scott» (X := (sp79)))
private theorem fact1095 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic1 _ _ fact331 («conditional_rule.closed-extension-b-space» (X := (sp79)))
private theorem fact1096 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic1 _ _ fact332 («conditional_rule.closed-extension-c-space» (X := (sp79)))
private theorem fact1097 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic0 _ _ fact333 («conditional_rule.closed-extension-core-compact» (X := (sp79)))
private theorem fact1098 : ¬(CompactSpace (sp56)) :=
  propLogic1 _ _ fact334 («conditional_rule.closed-extension-compact» (X := (sp79)))
private theorem fact1099 : LocallyCompactSpace (sp56) :=
  propLogic0 _ _ fact335 («conditional_rule.closed-extension-locally-compact» (X := (sp79)))
private theorem fact1100 : ¬(PrespectralSpace (sp56)) :=
  propLogic1 _ _ fact336 («conditional_rule.closed-extension-compact-open-basis» (X := (sp79)))
private theorem fact1101 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic0 _ _ fact337 («conditional_rule.closed-extension-coherent» (X := (sp79)))
private theorem fact1102 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic1 _ _ fact338 («conditional_rule.closed-extension-noetherian» (X := (sp79)))
private theorem fact1103 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2348 : Nonempty (sp79) := condition372
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp79)))
private theorem fact1104 : ¬(Finite (sp56)) :=
  propLogic1 _ _ fact340 («conditional_rule.closed-extension-finite» (X := (sp79)))
private theorem fact1105 : ¬(Countable (sp56)) :=
  propLogic1 _ _ fact341 («conditional_rule.closed-extension-countable» (X := (sp79)))
private theorem fact1106 : FirstCountableTopology (sp56) :=
  propLogic0 _ _ fact342 («conditional_rule.closed-extension-first-countable» (X := (sp79)))
private theorem fact1107 : ¬(SecondCountableTopology (sp56)) :=
  propLogic1 _ _ fact343 («conditional_rule.closed-extension-second-countable» (X := (sp79)))
private theorem fact1108 : BaireSpace (sp56) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp79)))
private theorem fact1109 : T0Space (sp56) :=
  propLogic0 _ _ fact345 («conditional_rule.closed-extension-t0» (X := (sp79)))
private theorem fact1110 : ¬(TopologyByExample.TDSpace (sp70)) :=
  propLogic24 _ _ _ Shared03.fact145 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1111 : ¬(T1Space (sp70)) :=
  propLogic24 _ _ _ Shared03.fact1828 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1112 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic24 _ _ _ Shared02.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1113 : ¬(T2Space (sp70)) :=
  propLogic24 _ _ _ Shared02.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1114 : TopologyByExample.DSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact699 Shared03.fact1015 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1115 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic83 _ _ _ fact965 Shared03.fact1017 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1116 : TopologyByExample.SoberSpace (sp70) :=
  propLogic83 _ _ _ fact967 Shared03.fact1016 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1117 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic20 _ _ _ Shared03.fact675 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1118 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic20 _ _ _ Shared03.fact703 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1119 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic20 _ _ _ Shared03.fact682 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1120 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic20 _ _ _ Shared03.fact690 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1121 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact695 Shared03.fact181 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1122 : ¬(CompactSpace (sp70)) :=
  propLogic20 _ _ _ Shared03.fact692 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1123 : LocallyCompactSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact694 Shared03.fact180 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1124 : ¬(PrespectralSpace (sp70)) :=
  propLogic20 _ _ _ Shared03.fact681 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1125 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact691 Shared03.fact163 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1126 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic20 _ _ _ Shared03.fact702 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1127 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic20 _ _ _ Shared03.fact680 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1128 : ¬(Finite (sp70)) :=
  propLogic20 _ _ _ Shared03.fact700 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1129 : ¬(Countable (sp70)) :=
  propLogic20 _ _ _ Shared03.fact698 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1130 : FirstCountableTopology (sp70) :=
  propLogic83 _ _ _ Shared03.fact701 Shared03.fact1027 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1131 : ¬(SecondCountableTopology (sp70)) :=
  propLogic20 _ _ _ Shared03.fact704 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1132 : BaireSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact688 Shared01.fact623 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1133 : T0Space (sp70) :=
  propLogic83 _ _ _ Shared03.fact705 Shared03.fact144 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1134 : TopologyByExample.TDSpace (sp75) :=
  propLogic45 _ _ Shared03.fact689 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1135 : ¬(T1Space (sp75)) :=
  have _h2413 : Nonempty TopologyByExample.LongRay := condition225
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1136 : ¬(TopologyByExample.KCSpace (sp75)) :=
  have _h2416 : Nonempty TopologyByExample.LongRay := condition225
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1137 : ¬(T2Space (sp75)) :=
  have _h2419 : Nonempty TopologyByExample.LongRay := condition225
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1138 : TopologyByExample.DSpace (sp75) :=
  propLogic45 _ _ Shared03.fact699 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1139 : TopologyByExample.WellFilteredSpace (sp75) :=
  propLogic45 _ _ fact965 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1140 : TopologyByExample.SoberSpace (sp75) :=
  propLogic45 _ _ fact967 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1141 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic42 _ _ Shared03.fact675 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1142 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic130 _ _ _ Shared03.fact703 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1143 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic44 _ _ Shared03.fact682 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1144 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic44 _ _ Shared03.fact690 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1145 : TopologyByExample.CoreCompactSpace (sp75) :=
  propLogic45 _ _ Shared03.fact695 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1146 : ¬(CompactSpace (sp75)) :=
  propLogic44 _ _ Shared03.fact692 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1147 : LocallyCompactSpace (sp75) :=
  propLogic45 _ _ Shared03.fact694 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1148 : ¬(PrespectralSpace (sp75)) :=
  propLogic44 _ _ Shared03.fact681 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1149 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic45 _ _ Shared03.fact691 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1150 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic44 _ _ Shared03.fact702 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1151 : ¬(ZeroDimensionalSpace (sp75)) :=
  have _h2448 : Nonempty TopologyByExample.LongRay := condition225
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1152 : ¬(Finite (sp75)) :=
  propLogic44 _ _ Shared03.fact700 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1153 : ¬(Countable (sp75)) :=
  propLogic44 _ _ Shared03.fact698 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1154 : FirstCountableTopology (sp75) :=
  propLogic45 _ _ Shared03.fact701 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1155 : ¬(SecondCountableTopology (sp75)) :=
  propLogic44 _ _ Shared03.fact704 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1156 : BaireSpace (sp75) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1157 : T0Space (sp75) :=
  propLogic45 _ _ Shared03.fact705 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1158 : TopologyByExample.TDSpace (sp77) :=
  propLogic0 _ _ Shared03.fact689 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1159 : ¬(T1Space (sp77)) :=
  have _h2465 : Nonempty TopologyByExample.LongRay := condition225
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1160 : ¬(TopologyByExample.KCSpace (sp77)) :=
  have _h2468 : Nonempty TopologyByExample.LongRay := condition225
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1161 : ¬(T2Space (sp77)) :=
  have _h2471 : Nonempty TopologyByExample.LongRay := condition225
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1162 : TopologyByExample.DSpace (sp77) :=
  propLogic0 _ _ Shared03.fact699 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1163 : TopologyByExample.WellFilteredSpace (sp77) :=
  propLogic0 _ _ fact965 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1164 : TopologyByExample.SoberSpace (sp77) :=
  propLogic0 _ _ fact967 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1165 : ¬(AlexandrovDiscrete (sp77)) :=
  propLogic1 _ _ Shared03.fact675 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1166 : ¬(TopologyByExample.ScottTopologySpace (sp77)) :=
  propLogic1 _ _ Shared03.fact703 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1167 : ¬(TopologyByExample.BSpace (sp77)) :=
  propLogic1 _ _ Shared03.fact682 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1168 : ¬(TopologyByExample.CSpace (sp77)) :=
  propLogic1 _ _ Shared03.fact690 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1169 : TopologyByExample.CoreCompactSpace (sp77) :=
  propLogic0 _ _ Shared03.fact695 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1170 : CompactSpace (sp77) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1171 : LocallyCompactSpace (sp77) :=
  propLogic0 _ _ Shared03.fact694 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1172 : ¬(PrespectralSpace (sp77)) :=
  propLogic1 _ _ Shared03.fact681 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1173 : TopologyByExample.CoherentSpace (sp77) :=
  propLogic0 _ _ Shared03.fact691 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1174 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  propLogic1 _ _ Shared03.fact702 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1175 : ¬(ZeroDimensionalSpace (sp77)) :=
  have _h2500 : Nonempty TopologyByExample.LongRay := condition225
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1176 : ¬(Finite (sp77)) :=
  propLogic1 _ _ Shared03.fact700 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1177 : ¬(Countable (sp77)) :=
  propLogic1 _ _ Shared03.fact698 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1178 : FirstCountableTopology (sp77) :=
  propLogic0 _ _ Shared03.fact701 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1179 : ¬(SecondCountableTopology (sp77)) :=
  propLogic1 _ _ Shared03.fact704 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1180 : BaireSpace (sp77) :=
  propLogic0 _ _ Shared03.fact688 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1181 : T0Space (sp77) :=
  propLogic0 _ _ Shared03.fact705 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1182 : TopologyByExample.TDSpace (sp27) :=
  propLogic40 _ _ _ Shared00.fact714 Shared00.fact1205 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1183 : ¬(T1Space (sp27)) :=
  propLogic34 _ _ _ Shared00.fact1208 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1184 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic34 _ _ _ Shared00.fact1196 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1185 : ¬(T2Space (sp27)) :=
  propLogic34 _ _ _ Shared00.fact1209 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1186 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic34 _ _ _ Shared00.fact1192 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1187 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic34 _ _ _ Shared00.fact1210 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1188 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic34 _ _ _ Shared00.fact1203 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1189 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic31 _ _ _ Shared00.fact687 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1190 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic31 _ _ _ Shared00.fact715 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1191 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic31 _ _ _ Shared00.fact693 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1192 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic31 _ _ _ Shared00.fact692 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1193 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic31 _ _ _ Shared00.fact704 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1194 : ¬(CompactSpace (sp27)) :=
  propLogic31 _ _ _ Shared00.fact699 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1195 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic31 _ _ _ Shared00.fact691 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1196 : ¬(PrespectralSpace (sp27)) :=
  propLogic31 _ _ _ Shared00.fact700 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1197 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic34 _ _ _ Shared00.fact1190 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1198 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic31 _ _ _ Shared00.fact713 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1199 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic31 _ _ _ Shared00.fact718 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1200 : ¬(Finite (sp27)) :=
  propLogic31 _ _ _ Shared00.fact710 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1201 : ¬(Countable (sp27)) :=
  propLogic31 _ _ _ Shared00.fact707 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1202 : FirstCountableTopology (sp27) :=
  propLogic40 _ _ _ Shared00.fact712 Shared00.fact1195 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1203 : SecondCountableTopology (sp27) :=
  propLogic40 _ _ _ Shared00.fact711 Shared00.fact1199 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1204 : BaireSpace (sp27) :=
  propLogic40 _ _ _ Shared00.fact694 Shared00.fact1189 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1205 : T0Space (sp27) :=
  propLogic40 _ _ _ Shared00.fact716 Shared00.fact1206 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1206 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic34 _ _ _ Shared02.fact1307 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1207 : ¬(T1Space (sp37)) :=
  propLogic34 _ _ _ Shared02.fact1310 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1208 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic34 _ _ _ Shared02.fact1300 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1209 : ¬(T2Space (sp37)) :=
  propLogic34 _ _ _ Shared02.fact1312 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1210 : TopologyByExample.DSpace (sp37) :=
  propLogic40 _ _ _ Shared00.fact708 Shared02.fact1295 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1211 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic40 _ _ _ Shared00.fact717 Shared02.fact1314 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1212 : TopologyByExample.SoberSpace (sp37) :=
  propLogic40 _ _ _ Shared00.fact703 Shared02.fact1306 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1213 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic31 _ _ _ Shared00.fact687 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1214 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic31 _ _ _ Shared00.fact715 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1215 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic31 _ _ _ Shared00.fact693 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1216 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic31 _ _ _ Shared00.fact692 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1217 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic31 _ _ _ Shared00.fact704 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1218 : ¬(CompactSpace (sp37)) :=
  propLogic31 _ _ _ Shared00.fact699 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1219 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic31 _ _ _ Shared00.fact691 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1220 : ¬(PrespectralSpace (sp37)) :=
  propLogic31 _ _ _ Shared00.fact700 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1221 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic34 _ _ _ Shared02.fact1288 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1222 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic31 _ _ _ Shared00.fact713 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1223 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic31 _ _ _ Shared00.fact718 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1224 : ¬(Finite (sp37)) :=
  propLogic31 _ _ _ Shared00.fact710 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1225 : ¬(Countable (sp37)) :=
  propLogic31 _ _ _ Shared00.fact707 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1226 : FirstCountableTopology (sp37) :=
  propLogic40 _ _ _ Shared00.fact712 Shared02.fact1298 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1227 : SecondCountableTopology (sp37) :=
  propLogic40 _ _ _ Shared00.fact711 Shared02.fact1304 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1228 : BaireSpace (sp37) :=
  propLogic40 _ _ _ Shared00.fact694 Shared02.fact1286 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1229 : T0Space (sp37) :=
  propLogic40 _ _ _ Shared00.fact716 Shared02.fact1308 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1230 : TopologyByExample.TDSpace (sp65) :=
  propLogic33 _ _ _ Shared03.fact1473 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1231 : T1Space (sp65) :=
  propLogic33 _ _ _ Shared03.fact1431 Shared03.fact0 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1232 : Nonempty TopologyByExample.MetricFan := by
  have h2615 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h2615
private theorem fact1233 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h2616 : Nonempty TopologyByExample.MetricFan := condition1232
  have _h2617 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic74 _ _ _ Shared03.fact19 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1234 : ¬(T2Space (sp65)) :=
  have _h2620 : Nonempty TopologyByExample.MetricFan := condition1232
  have _h2621 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic34 _ _ _ Shared03.fact24 («conditional_rule.product-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1235 : TopologyByExample.DSpace (sp65) :=
  propLogic33 _ _ _ Shared03.fact1467 Shared03.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1236 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic33 _ _ _ Shared02.fact736 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1237 : TopologyByExample.SoberSpace (sp65) :=
  propLogic33 _ _ _ Shared03.fact1421 Shared03.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1238 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h2630 : Nonempty TopologyByExample.MetricFan := condition1232
  have _h2631 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic34 _ _ _ Shared03.fact3 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1239 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h2634 : Nonempty TopologyByExample.MetricFan := condition1232
  have _h2635 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic36 _ _ _ _ _ Shared03.fact21 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1240 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h2638 : Nonempty TopologyByExample.MetricFan := condition1232
  have _h2639 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic34 _ _ _ Shared03.fact5 («conditional_rule.product-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1241 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h2642 : Nonempty TopologyByExample.MetricFan := condition1232
  have _h2643 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic34 _ _ _ Shared03.fact4 («conditional_rule.product-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1242 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h2646 : Nonempty TopologyByExample.MetricFan := condition1232
  have _h2647 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic31 _ _ _ Shared03.fact1422 («conditional_rule.product-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1243 : ¬(CompactSpace (sp65)) :=
  have _h2650 : Nonempty TopologyByExample.MetricFan := condition1232
  have _h2651 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic31 _ _ _ Shared02.fact722 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1244 : ¬(LocallyCompactSpace (sp65)) :=
  have _h2654 : Nonempty TopologyByExample.MetricFan := condition1232
  have _h2655 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic133 _ _ _ Shared03.fact1415 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1245 : ¬(PrespectralSpace (sp65)) :=
  have _h2658 : Nonempty TopologyByExample.MetricFan := condition1232
  have _h2659 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic31 _ _ _ Shared03.fact1416 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1246 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  have _h2662 : Nonempty TopologyByExample.MetricFan := condition1232
  have _h2663 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic73 _ _ _ _ _ Shared03.fact11 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1247 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h2666 : Nonempty TopologyByExample.MetricFan := condition1232
  have _h2667 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic34 _ _ _ Shared03.fact20 («conditional_rule.product-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1248 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h2670 : Nonempty TopologyByExample.MetricFan := condition1232
  have _h2671 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic34 _ _ _ Shared03.fact1 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1249 : ¬(Finite (sp65)) :=
  have _h2674 : Nonempty TopologyByExample.MetricFan := condition1232
  have _h2675 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic34 _ _ _ Shared03.fact16 («conditional_rule.product-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1250 : ¬(Countable (sp65)) :=
  have _h2678 : Nonempty TopologyByExample.MetricFan := condition1232
  have _h2679 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic34 _ _ _ Shared03.fact14 («conditional_rule.product-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1251 : FirstCountableTopology (sp65) :=
  propLogic33 _ _ _ Shared03.fact1436 Shared03.fact18 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1252 : SecondCountableTopology (sp65) :=
  propLogic33 _ _ _ Shared02.fact733 Shared03.fact17 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1253 : BaireSpace (sp65) :=
  have _h2686 : Nonempty TopologyByExample.MetricFan := condition1232
  have _h2687 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic72 _ _ _ _ _ _ _ Shared03.fact1406 Shared03.fact7 Shared03.fact9 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1254 : T0Space (sp65) :=
  propLogic33 _ _ _ Shared03.fact1453 Shared03.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1255 : TopologyByExample.TDSpace (sp7) :=
  propLogic0 _ _ fact1182 («conditional_rule.open-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1256 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2696 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2696
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1257 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2697 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1256
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2697
  have h2698 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2698
  have h2695 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1258 : Nonempty (sp27) := by
  have h2699 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1257
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2699
  have h2694 : Nonempty (sp27) := inferInstance
  exact h2694
private theorem fact1259 : ¬(T1Space (sp7)) :=
  have _h2700 : Nonempty (sp27) := condition1258
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact1260 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2703 : Nonempty (sp27) := condition1258
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact1261 : ¬(T2Space (sp7)) :=
  have _h2706 : Nonempty (sp27) := condition1258
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact1262 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic1 _ _ fact1186 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact1263 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic1 _ _ fact1187 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact1264 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic1 _ _ fact1188 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact1265 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic1 _ _ fact1189 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact1266 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic1 _ _ fact1190 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact1267 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic1 _ _ fact1191 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact1268 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic1 _ _ fact1192 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact1269 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic1 _ _ fact1193 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact1270 : CompactSpace (sp7) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact1271 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic1 _ _ fact1195 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact1272 : ¬(PrespectralSpace (sp7)) :=
  propLogic1 _ _ fact1196 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact1273 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic1 _ _ fact1197 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact1274 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic1 _ _ fact1198 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact1275 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2735 : Nonempty (sp27) := condition1258
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact1276 : ¬(Finite (sp7)) :=
  propLogic1 _ _ fact1200 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact1277 : ¬(Countable (sp7)) :=
  propLogic1 _ _ fact1201 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact1278 : FirstCountableTopology (sp7) :=
  propLogic0 _ _ fact1202 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact1279 : SecondCountableTopology (sp7) :=
  propLogic0 _ _ fact1203 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact1280 : BaireSpace (sp7) :=
  propLogic0 _ _ fact1204 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact1281 : T0Space (sp7) :=
  propLogic0 _ _ fact1205 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact1282 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic1 _ _ fact1206 («conditional_rule.open-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1283 : Nonempty TopologyByExample.Telophase := by
  have h2754 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2754
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1284 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2755 : Nonempty TopologyByExample.Telophase := condition1283
  let : Nonempty TopologyByExample.Telophase := h2755
  have h2756 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  let : Nonempty TopologyByExample.NatTopScottSpace := h2756
  have h2753 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1285 : Nonempty (sp37) := by
  have h2757 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1284
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2757
  have h2752 : Nonempty (sp37) := inferInstance
  exact h2752
private theorem fact1286 : ¬(T1Space (sp14)) :=
  have _h2758 : Nonempty (sp37) := condition1285
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact1287 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2761 : Nonempty (sp37) := condition1285
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact1288 : ¬(T2Space (sp14)) :=
  have _h2764 : Nonempty (sp37) := condition1285
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact1289 : TopologyByExample.DSpace (sp14) :=
  propLogic0 _ _ fact1210 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact1290 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic0 _ _ fact1211 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact1291 : TopologyByExample.SoberSpace (sp14) :=
  propLogic0 _ _ fact1212 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact1292 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic1 _ _ fact1213 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact1293 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic1 _ _ fact1214 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact1294 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic1 _ _ fact1215 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact1295 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic1 _ _ fact1216 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact1296 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic1 _ _ fact1217 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact1297 : CompactSpace (sp14) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact1298 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic1 _ _ fact1219 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact1299 : ¬(PrespectralSpace (sp14)) :=
  propLogic1 _ _ fact1220 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact1300 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic1 _ _ fact1221 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact1301 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic1 _ _ fact1222 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact1302 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2793 : Nonempty (sp37) := condition1285
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1303 : ¬(Finite (sp14)) :=
  propLogic1 _ _ fact1224 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact1304 : ¬(Countable (sp14)) :=
  propLogic1 _ _ fact1225 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact1305 : FirstCountableTopology (sp14) :=
  propLogic0 _ _ fact1226 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact1306 : SecondCountableTopology (sp14) :=
  propLogic0 _ _ fact1227 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact1307 : BaireSpace (sp14) :=
  propLogic0 _ _ fact1228 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact1308 : T0Space (sp14) :=
  propLogic0 _ _ fact1229 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact1309 : TopologyByExample.TDSpace (sp32) :=
  propLogic0 _ _ fact1230 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1310 : Nonempty (sp65) := by
  have h2811 : Nonempty TopologyByExample.MetricFan := condition1232
  let : Nonempty TopologyByExample.MetricFan := h2811
  have h2812 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2812
  have h2810 : Nonempty (sp65) := inferInstance
  exact h2810
private theorem fact1311 : ¬(T1Space (sp32)) :=
  have _h2813 : Nonempty (sp65) := condition1310
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact1312 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2816 : Nonempty (sp65) := condition1310
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact1313 : ¬(T2Space (sp32)) :=
  have _h2819 : Nonempty (sp65) := condition1310
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact1314 : TopologyByExample.DSpace (sp32) :=
  propLogic0 _ _ fact1235 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact1315 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic0 _ _ fact1236 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact1316 : TopologyByExample.SoberSpace (sp32) :=
  propLogic0 _ _ fact1237 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact1317 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic1 _ _ fact1238 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact1318 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic1 _ _ fact1239 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact1319 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic1 _ _ fact1240 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact1320 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic1 _ _ fact1241 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact1321 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic1 _ _ fact1242 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact1322 : CompactSpace (sp32) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact1323 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic1 _ _ fact1244 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact1324 : ¬(PrespectralSpace (sp32)) :=
  propLogic1 _ _ fact1245 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact1325 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic1 _ _ fact1246 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact1326 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic1 _ _ fact1247 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact1327 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2848 : Nonempty (sp65) := condition1310
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1328 : ¬(Finite (sp32)) :=
  propLogic1 _ _ fact1249 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact1329 : ¬(Countable (sp32)) :=
  propLogic1 _ _ fact1250 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact1330 : FirstCountableTopology (sp32) :=
  propLogic0 _ _ fact1251 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact1331 : SecondCountableTopology (sp32) :=
  propLogic0 _ _ fact1252 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact1332 : BaireSpace (sp32) :=
  propLogic0 _ _ fact1253 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact1333 : T0Space (sp32) :=
  propLogic0 _ _ fact1254 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact1334 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp61)) :=
  propLogic0 _ _ fact53 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1335 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp35)) :=
  propLogic0 _ _ fact399 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1336 : ¬(TopologyByExample.TDSpace (sp59)) :=
  have _h2867 : Nonempty (sp81) := condition24
  have _h2868 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  propLogic24 _ _ _ Shared03.fact145 («conditional_rule.product-t-d» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1337 : ¬(T1Space (sp59)) :=
  have _h2871 : Nonempty (sp81) := condition24
  have _h2872 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  propLogic24 _ _ _ Shared03.fact1828 («conditional_rule.product-t1» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1338 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h2875 : Nonempty (sp81) := condition24
  have _h2876 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  propLogic65 _ _ _ Shared02.fact705 («conditional_rule.product-kc-space-factors» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1339 : ¬(T2Space (sp59)) :=
  have _h2879 : Nonempty (sp81) := condition24
  have _h2880 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  propLogic20 _ _ _ Shared02.fact707 («conditional_rule.product-t2» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1340 : TopologyByExample.DSpace (sp59) :=
  propLogic23 _ _ _ Shared03.fact1237 Shared03.fact1015 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1341 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic23 _ _ _ Shared02.fact708 Shared03.fact1017 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1342 : TopologyByExample.SoberSpace (sp59) :=
  propLogic23 _ _ _ Shared02.fact706 Shared03.fact1016 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1343 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h2889 : Nonempty (sp81) := condition24
  have _h2890 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  propLogic20 _ _ _ Shared02.fact297 («conditional_rule.product-alexandrov» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1344 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h2893 : Nonempty (sp81) := condition24
  have _h2894 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  propLogic26 _ _ _ _ _ Shared02.fact362 («conditional_rule.product-scott-transfers» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1345 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h2897 : Nonempty (sp81) := condition24
  have _h2898 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  propLogic20 _ _ _ Shared02.fact296 («conditional_rule.product-b-space» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1346 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h2901 : Nonempty (sp81) := condition24
  have _h2902 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  propLogic20 _ _ _ Shared02.fact305 («conditional_rule.product-c-space» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1347 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic23 _ _ _ Shared03.fact1229 Shared03.fact181 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1348 : ¬(CompactSpace (sp59)) :=
  have _h2907 : Nonempty (sp81) := condition24
  have _h2908 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  propLogic20 _ _ _ Shared03.fact1224 («conditional_rule.product-compact» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1349 : LocallyCompactSpace (sp59) :=
  propLogic23 _ _ _ Shared03.fact1228 Shared03.fact180 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1350 : ¬(PrespectralSpace (sp59)) :=
  have _h2913 : Nonempty (sp81) := condition24
  have _h2914 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  propLogic20 _ _ _ Shared03.fact1226 («conditional_rule.product-compact-open-basis» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1351 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h2917 : Nonempty (sp81) := condition24
  have _h2918 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  propLogic22 _ _ _ _ _ Shared03.fact1220 («conditional_rule.product-coherent-transfers» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1352 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h2921 : Nonempty (sp81) := condition24
  have _h2922 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  propLogic20 _ _ _ Shared03.fact1241 («conditional_rule.product-noetherian» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1353 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h2925 : Nonempty (sp81) := condition24
  have _h2926 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  propLogic20 _ _ _ Shared02.fact709 («conditional_rule.product-zero-dimensional» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1354 : ¬(Finite (sp59)) :=
  have _h2929 : Nonempty (sp81) := condition24
  have _h2930 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  propLogic20 _ _ _ Shared02.fact345 («conditional_rule.product-finite» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1355 : ¬(Countable (sp59)) :=
  have _h2933 : Nonempty (sp81) := condition24
  have _h2934 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  propLogic20 _ _ _ Shared03.fact1234 («conditional_rule.product-countable» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1356 : FirstCountableTopology (sp59) :=
  propLogic23 _ _ _ Shared02.fact348 Shared03.fact1027 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1357 : SecondCountableTopology (sp59) :=
  propLogic23 _ _ _ Shared02.fact365 Shared03.fact1026 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1358 : BaireSpace (sp59) :=
  have _h2941 : Nonempty (sp81) := condition24
  have _h2942 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  propLogic67 _ _ _ _ _ _ _ Shared02.fact704 Shared03.fact180 Shared03.fact1017 («conditional_rule.product-baire-transfers» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1359 : T0Space (sp59) :=
  propLogic23 _ _ _ Shared03.fact1246 Shared03.fact144 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp81)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1360 : TopologyByExample.TDSpace (sp64) :=
  propLogic45 _ _ Shared02.fact304 («conditional_rule.closed-extension-t-d» (X := (sp81)))
private theorem fact1361 : ¬(T1Space (sp64)) :=
  have _h2949 : Nonempty (sp81) := condition24
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp81)))
private theorem fact1362 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2952 : Nonempty (sp81) := condition24
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp81)))
private theorem fact1363 : ¬(T2Space (sp64)) :=
  have _h2955 : Nonempty (sp81) := condition24
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp81)))
private theorem fact1364 : TopologyByExample.DSpace (sp64) :=
  propLogic45 _ _ Shared03.fact1237 («conditional_rule.closed-extension-d-space» (X := (sp81)))
private theorem fact1365 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic45 _ _ Shared02.fact708 («conditional_rule.closed-extension-well-filtered» (X := (sp81)))
private theorem fact1366 : TopologyByExample.SoberSpace (sp64) :=
  propLogic45 _ _ Shared02.fact706 («conditional_rule.closed-extension-sober» (X := (sp81)))
private theorem fact1367 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic42 _ _ Shared02.fact297 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp81)))
private theorem fact1368 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic130 _ _ _ Shared02.fact362 («conditional_rule.closed-extension-scott» (X := (sp81)))
private theorem fact1369 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic44 _ _ Shared02.fact296 («conditional_rule.closed-extension-b-space» (X := (sp81)))
private theorem fact1370 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic44 _ _ Shared02.fact305 («conditional_rule.closed-extension-c-space» (X := (sp81)))
private theorem fact1371 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic45 _ _ Shared03.fact1229 («conditional_rule.closed-extension-core-compact» (X := (sp81)))
private theorem fact1372 : ¬(CompactSpace (sp64)) :=
  propLogic44 _ _ Shared03.fact1224 («conditional_rule.closed-extension-compact» (X := (sp81)))
private theorem fact1373 : LocallyCompactSpace (sp64) :=
  propLogic45 _ _ Shared03.fact1228 («conditional_rule.closed-extension-locally-compact» (X := (sp81)))
private theorem fact1374 : ¬(PrespectralSpace (sp64)) :=
  propLogic44 _ _ Shared03.fact1226 («conditional_rule.closed-extension-compact-open-basis» (X := (sp81)))
private theorem fact1375 : ¬(TopologyByExample.CoherentSpace (sp64)) :=
  propLogic44 _ _ Shared03.fact1220 («conditional_rule.closed-extension-coherent» (X := (sp81)))
private theorem fact1376 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic44 _ _ Shared03.fact1241 («conditional_rule.closed-extension-noetherian» (X := (sp81)))
private theorem fact1377 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2984 : Nonempty (sp81) := condition24
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp81)))
private theorem fact1378 : ¬(Finite (sp64)) :=
  propLogic44 _ _ Shared02.fact345 («conditional_rule.closed-extension-finite» (X := (sp81)))
private theorem fact1379 : ¬(Countable (sp64)) :=
  propLogic44 _ _ Shared03.fact1234 («conditional_rule.closed-extension-countable» (X := (sp81)))
private theorem fact1380 : FirstCountableTopology (sp64) :=
  propLogic45 _ _ Shared02.fact348 («conditional_rule.closed-extension-first-countable» (X := (sp81)))
private theorem fact1381 : SecondCountableTopology (sp64) :=
  propLogic45 _ _ Shared02.fact365 («conditional_rule.closed-extension-second-countable» (X := (sp81)))
private theorem fact1382 : BaireSpace (sp64) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp81)))
private theorem fact1383 : T0Space (sp64) :=
  propLogic45 _ _ Shared03.fact1246 («conditional_rule.closed-extension-t0» (X := (sp81)))
private theorem fact1384 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic1 _ _ fact450 («conditional_rule.closed-extension-t-d» (X := (sp11)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1385 : Nonempty (CofiniteTopology ℕ) := by
  have h3004 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3004
  have h3003 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3004
    exact (inferInstance))
  exact h3003
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1386 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3005 : Nonempty (CofiniteTopology ℕ) := condition1385
  let : Nonempty (CofiniteTopology ℕ) := h3005
  have h3006 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  let : Nonempty TopologyByExample.NatTopScottSpace := h3006
  have h3002 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3002
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1387 : Nonempty (sp11) := by
  have h3007 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1386
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3007
  have h3001 : Nonempty (sp11) := inferInstance
  exact h3001
private theorem fact1388 : ¬(T1Space (sp2)) :=
  have _h3008 : Nonempty (sp11) := condition1387
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp11)))
private theorem fact1389 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h3011 : Nonempty (sp11) := condition1387
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp11)))
private theorem fact1390 : ¬(T2Space (sp2)) :=
  have _h3014 : Nonempty (sp11) := condition1387
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp11)))
private theorem fact1391 : TopologyByExample.DSpace (sp2) :=
  propLogic0 _ _ fact455 («conditional_rule.closed-extension-d-space» (X := (sp11)))
private theorem fact1392 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic1 _ _ fact456 («conditional_rule.closed-extension-well-filtered» (X := (sp11)))
private theorem fact1393 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic1 _ _ fact457 («conditional_rule.closed-extension-sober» (X := (sp11)))
private theorem fact1394 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic5 _ _ fact458 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp11)))
private theorem fact1395 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic27 _ _ _ fact459 («conditional_rule.closed-extension-scott» (X := (sp11)))
private theorem fact1396 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic1 _ _ fact460 («conditional_rule.closed-extension-b-space» (X := (sp11)))
private theorem fact1397 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic1 _ _ fact461 («conditional_rule.closed-extension-c-space» (X := (sp11)))
private theorem fact1398 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic0 _ _ fact463 («conditional_rule.closed-extension-core-compact» (X := (sp11)))
private theorem fact1399 : ¬(CompactSpace (sp2)) :=
  propLogic1 _ _ fact467 («conditional_rule.closed-extension-compact» (X := (sp11)))
private theorem fact1400 : LocallyCompactSpace (sp2) :=
  propLogic0 _ _ fact469 («conditional_rule.closed-extension-locally-compact» (X := (sp11)))
private theorem fact1401 : PrespectralSpace (sp2) :=
  propLogic0 _ _ fact471 («conditional_rule.closed-extension-compact-open-basis» (X := (sp11)))
private theorem fact1402 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic1 _ _ fact473 («conditional_rule.closed-extension-coherent» (X := (sp11)))
private theorem fact1403 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic1 _ _ fact475 («conditional_rule.closed-extension-noetherian» (X := (sp11)))
private theorem fact1404 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h3043 : Nonempty (sp11) := condition1387
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp11)))
private theorem fact1405 : ¬(Finite (sp2)) :=
  propLogic1 _ _ fact477 («conditional_rule.closed-extension-finite» (X := (sp11)))
private theorem fact1406 : ¬(Countable (sp2)) :=
  propLogic1 _ _ fact479 («conditional_rule.closed-extension-countable» (X := (sp11)))
private theorem fact1407 : FirstCountableTopology (sp2) :=
  propLogic0 _ _ fact481 («conditional_rule.closed-extension-first-countable» (X := (sp11)))
private theorem fact1408 : SecondCountableTopology (sp2) :=
  propLogic0 _ _ fact483 («conditional_rule.closed-extension-second-countable» (X := (sp11)))
private theorem fact1409 : BaireSpace (sp2) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp11)))
private theorem fact1410 : T0Space (sp2) :=
  propLogic0 _ _ fact486 («conditional_rule.closed-extension-t0» (X := (sp11)))
private theorem fact1411 : TopologyByExample.TDSpace (sp13) :=
  propLogic0 _ _ fact487 («conditional_rule.closed-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1412 : Nonempty (sp38) := by
  have h3061 : Nonempty TopologyByExample.KhalimskyLine := condition464
  let : Nonempty TopologyByExample.KhalimskyLine := h3061
  have h3060 : Nonempty (sp38) := inferInstance
  exact h3060
private theorem fact1413 : ¬(T1Space (sp13)) :=
  have _h3062 : Nonempty (sp38) := condition1412
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1414 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h3065 : Nonempty (sp38) := condition1412
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1415 : ¬(T2Space (sp13)) :=
  have _h3068 : Nonempty (sp38) := condition1412
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1416 : TopologyByExample.DSpace (sp13) :=
  propLogic0 _ _ fact491 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1417 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic1 _ _ fact492 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1418 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic1 _ _ fact493 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1419 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic5 _ _ fact494 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1420 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic27 _ _ _ fact495 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1421 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic1 _ _ fact496 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1422 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic1 _ _ fact497 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1423 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic0 _ _ fact498 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1424 : ¬(CompactSpace (sp13)) :=
  propLogic1 _ _ fact499 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1425 : LocallyCompactSpace (sp13) :=
  propLogic0 _ _ fact500 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1426 : PrespectralSpace (sp13) :=
  propLogic0 _ _ fact501 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1427 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic1 _ _ fact502 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1428 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic1 _ _ fact503 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1429 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h3097 : Nonempty (sp38) := condition1412
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1430 : ¬(Finite (sp13)) :=
  propLogic1 _ _ fact505 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1431 : ¬(Countable (sp13)) :=
  propLogic1 _ _ fact506 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1432 : FirstCountableTopology (sp13) :=
  propLogic0 _ _ fact507 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1433 : SecondCountableTopology (sp13) :=
  propLogic0 _ _ fact508 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1434 : BaireSpace (sp13) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1435 : T0Space (sp13) :=
  propLogic0 _ _ fact510 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1436 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic37 _ _ _ Shared03.fact145 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1437 : ¬(T1Space (sp26)) :=
  propLogic37 _ _ _ Shared03.fact1828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1438 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic37 _ _ _ Shared02.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1439 : ¬(T2Space (sp26)) :=
  propLogic37 _ _ _ Shared02.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1440 : TopologyByExample.DSpace (sp26) :=
  propLogic41 _ _ _ Shared03.fact1015 fact454 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1441 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic33 _ _ _ Shared02.fact701 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1442 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic41 _ _ _ Shared03.fact1017 fact1441 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1443 : TopologyByExample.SoberSpace (sp60) :=
  propLogic33 _ _ _ Shared02.fact698 Shared03.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1444 : TopologyByExample.SoberSpace (sp26) :=
  propLogic41 _ _ _ Shared03.fact1016 fact1443 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1445 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic37 _ _ _ Shared03.fact146 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1446 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h3133 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3134 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic36 _ _ _ _ _ Shared03.fact21 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1447 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic38 _ _ _ fact1446 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1448 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h3139 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3140 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic34 _ _ _ Shared03.fact5 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1449 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic38 _ _ _ fact1448 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1450 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h3145 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3146 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic34 _ _ _ Shared03.fact4 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1451 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic38 _ _ _ fact1450 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1452 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic41 _ _ _ Shared03.fact181 fact462 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1453 : ¬(CompactSpace (sp26)) :=
  propLogic38 _ _ _ fact466 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1454 : LocallyCompactSpace (sp26) :=
  propLogic41 _ _ _ Shared03.fact180 fact468 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1455 : PrespectralSpace (sp26) :=
  propLogic41 _ _ _ Shared03.fact1022 fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1456 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic38 _ _ _ fact472 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1457 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic38 _ _ _ fact474 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1458 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic37 _ _ _ Shared02.fact1316 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1459 : ¬(Finite (sp26)) :=
  propLogic37 _ _ _ Shared03.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1460 : ¬(Countable (sp26)) :=
  propLogic38 _ _ _ fact478 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1461 : FirstCountableTopology (sp26) :=
  propLogic41 _ _ _ Shared03.fact1027 fact480 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1462 : SecondCountableTopology (sp26) :=
  propLogic41 _ _ _ Shared03.fact1026 fact482 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1463 : BaireSpace (sp60) :=
  have _h3173 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3174 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic72 _ _ _ _ _ _ _ Shared03.fact1852 Shared03.fact7 Shared03.fact9 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1464 : BaireSpace (sp26) :=
  propLogic41 _ _ _ Shared01.fact623 fact1463 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1465 : T0Space (sp26) :=
  propLogic41 _ _ _ Shared03.fact144 fact485 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1466 : TopologyByExample.TDSpace (sp60) :=
  propLogic33 _ _ _ Shared02.fact699 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1467 : ¬(T1Space (sp60)) :=
  have _h3182 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3183 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic31 _ _ _ Shared03.fact1583 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1468 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3186 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3187 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic74 _ _ _ Shared03.fact19 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1469 : ¬(T2Space (sp60)) :=
  have _h3190 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3191 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic34 _ _ _ Shared03.fact24 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1470 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h3194 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3195 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic34 _ _ _ Shared03.fact3 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1471 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3198 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3199 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic34 _ _ _ Shared03.fact1 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1472 : ¬(Finite (sp60)) :=
  have _h3202 : Nonempty TopologyByExample.KhalimskyLine := condition464
  have _h3203 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition465
  propLogic34 _ _ _ Shared03.fact16 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1473 : TopologyByExample.TDSpace (sp68) :=
  propLogic83 _ _ _ Shared00.fact714 Shared02.fact757 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1474 : ¬(T1Space (sp68)) :=
  propLogic24 _ _ _ Shared02.fact758 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1475 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic24 _ _ _ Shared02.fact751 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1476 : ¬(T2Space (sp68)) :=
  propLogic24 _ _ _ Shared02.fact759 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1477 : ¬(TopologyByExample.DSpace (sp68)) :=
  propLogic24 _ _ _ Shared03.fact1670 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1478 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic24 _ _ _ Shared03.fact1890 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1479 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic24 _ _ _ Shared03.fact1891 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1480 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic20 _ _ _ Shared00.fact687 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1481 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic20 _ _ _ Shared00.fact715 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1482 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic20 _ _ _ Shared00.fact693 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1483 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic20 _ _ _ Shared00.fact692 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1484 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic20 _ _ _ Shared00.fact704 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1485 : ¬(CompactSpace (sp68)) :=
  propLogic20 _ _ _ Shared00.fact699 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1486 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic20 _ _ _ Shared00.fact691 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1487 : ¬(PrespectralSpace (sp68)) :=
  propLogic20 _ _ _ Shared00.fact700 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1488 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic83 _ _ _ Shared00.fact696 Shared03.fact1872 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1489 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic20 _ _ _ Shared00.fact713 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1490 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic20 _ _ _ Shared00.fact718 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1491 : ¬(Finite (sp68)) :=
  propLogic20 _ _ _ Shared00.fact710 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1492 : ¬(Countable (sp68)) :=
  propLogic20 _ _ _ Shared00.fact707 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1493 : FirstCountableTopology (sp68) :=
  propLogic83 _ _ _ Shared00.fact712 Shared03.fact1878 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1494 : SecondCountableTopology (sp68) :=
  propLogic83 _ _ _ Shared00.fact711 Shared03.fact1887 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1495 : BaireSpace (sp68) :=
  propLogic83 _ _ _ Shared00.fact694 Shared03.fact1646 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1496 : T0Space (sp68) :=
  propLogic83 _ _ _ Shared00.fact716 Shared03.fact1685 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1497 : TopologyByExample.TDSpace (sp34) :=
  propLogic0 _ _ fact1473 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1498 : Nonempty (sp68) := by
  have h3257 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1256
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3257
  have h3256 : Nonempty (sp68) := inferInstance
  exact h3256
private theorem fact1499 : ¬(T1Space (sp34)) :=
  have _h3258 : Nonempty (sp68) := condition1498
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact1500 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h3261 : Nonempty (sp68) := condition1498
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact1501 : ¬(T2Space (sp34)) :=
  have _h3264 : Nonempty (sp68) := condition1498
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact1502 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic1 _ _ fact1477 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact1503 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic1 _ _ fact1478 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact1504 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic1 _ _ fact1479 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact1505 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic1 _ _ fact1480 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact1506 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic1 _ _ fact1481 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact1507 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic1 _ _ fact1482 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact1508 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic1 _ _ fact1483 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact1509 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic1 _ _ fact1484 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact1510 : CompactSpace (sp34) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact1511 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic1 _ _ fact1486 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact1512 : ¬(PrespectralSpace (sp34)) :=
  propLogic1 _ _ fact1487 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact1513 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic0 _ _ fact1488 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact1514 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic1 _ _ fact1489 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact1515 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h3293 : Nonempty (sp68) := condition1498
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1516 : ¬(Finite (sp34)) :=
  propLogic1 _ _ fact1491 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact1517 : ¬(Countable (sp34)) :=
  propLogic1 _ _ fact1492 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact1518 : FirstCountableTopology (sp34) :=
  propLogic0 _ _ fact1493 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact1519 : SecondCountableTopology (sp34) :=
  propLogic0 _ _ fact1494 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact1520 : BaireSpace (sp34) :=
  propLogic0 _ _ fact1495 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact1521 : T0Space (sp34) :=
  propLogic0 _ _ fact1496 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact1522 : TopologyByExample.TDSpace (sp23) :=
  propLogic41 _ _ _ Shared03.fact1473 Shared00.fact991 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1523 : ¬(T1Space (sp23)) :=
  propLogic38 _ _ _ Shared00.fact993 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1524 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic38 _ _ _ Shared00.fact986 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1525 : ¬(T2Space (sp23)) :=
  propLogic38 _ _ _ Shared00.fact994 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1526 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic38 _ _ _ Shared00.fact984 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1527 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic38 _ _ _ Shared00.fact995 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1528 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic38 _ _ _ Shared00.fact990 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1529 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic37 _ _ _ Shared02.fact711 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1530 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic37 _ _ _ Shared02.fact732 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1531 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic37 _ _ _ Shared02.fact714 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1532 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic37 _ _ _ Shared02.fact713 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1533 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic37 _ _ _ Shared03.fact1422 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1534 : ¬(CompactSpace (sp23)) :=
  propLogic37 _ _ _ Shared02.fact722 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1535 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic37 _ _ _ Shared03.fact1415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1536 : ¬(PrespectralSpace (sp23)) :=
  propLogic37 _ _ _ Shared03.fact1416 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1537 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic38 _ _ _ Shared00.fact979 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1538 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic37 _ _ _ Shared02.fact731 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1539 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic38 _ _ _ Shared00.fact996 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1540 : ¬(Finite (sp23)) :=
  propLogic37 _ _ _ Shared02.fact729 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1541 : Countable (sp23) :=
  propLogic41 _ _ _ Shared03.fact1426 Shared00.fact983 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1542 : FirstCountableTopology (sp23) :=
  propLogic41 _ _ _ Shared03.fact1436 Shared00.fact985 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1543 : SecondCountableTopology (sp23) :=
  propLogic41 _ _ _ Shared02.fact733 Shared00.fact989 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1544 : BaireSpace (sp23) :=
  propLogic41 _ _ _ Shared03.fact1406 Shared00.fact977 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1545 : T0Space (sp23) :=
  propLogic41 _ _ _ Shared03.fact1453 Shared00.fact992 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1546 : TopologyByExample.TDSpace (sp76) :=
  propLogic0 _ _ Shared03.fact1473 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MetricFan)))
private theorem fact1547 : ¬(T1Space (sp76)) :=
  have _h3358 : Nonempty TopologyByExample.MetricFan := condition1232
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MetricFan)))
private theorem fact1548 : ¬(TopologyByExample.KCSpace (sp76)) :=
  have _h3361 : Nonempty TopologyByExample.MetricFan := condition1232
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1549 : ¬(T2Space (sp76)) :=
  have _h3364 : Nonempty TopologyByExample.MetricFan := condition1232
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MetricFan)))
private theorem fact1550 : TopologyByExample.DSpace (sp76) :=
  propLogic0 _ _ Shared03.fact1467 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1551 : TopologyByExample.WellFilteredSpace (sp76) :=
  propLogic0 _ _ Shared02.fact736 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MetricFan)))
private theorem fact1552 : TopologyByExample.SoberSpace (sp76) :=
  propLogic0 _ _ Shared03.fact1421 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MetricFan)))
private theorem fact1553 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic1 _ _ Shared02.fact711 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MetricFan)))
private theorem fact1554 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic1 _ _ Shared02.fact732 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MetricFan)))
private theorem fact1555 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic1 _ _ Shared02.fact714 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1556 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic1 _ _ Shared02.fact713 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1557 : ¬(TopologyByExample.CoreCompactSpace (sp76)) :=
  propLogic1 _ _ Shared03.fact1422 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1558 : CompactSpace (sp76) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1559 : ¬(LocallyCompactSpace (sp76)) :=
  propLogic1 _ _ Shared03.fact1415 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1560 : ¬(PrespectralSpace (sp76)) :=
  propLogic1 _ _ Shared03.fact1416 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MetricFan)))
private theorem fact1561 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic0 _ _ Shared02.fact720 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MetricFan)))
private theorem fact1562 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic1 _ _ Shared02.fact731 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MetricFan)))
private theorem fact1563 : ¬(ZeroDimensionalSpace (sp76)) :=
  have _h3393 : Nonempty TopologyByExample.MetricFan := condition1232
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem fact1564 : ¬(Finite (sp76)) :=
  propLogic1 _ _ Shared02.fact729 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MetricFan)))
private theorem fact1565 : Countable (sp76) :=
  propLogic0 _ _ Shared03.fact1426 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1566 : FirstCountableTopology (sp76) :=
  propLogic0 _ _ Shared03.fact1436 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1567 : SecondCountableTopology (sp76) :=
  propLogic0 _ _ Shared02.fact733 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1568 : BaireSpace (sp76) :=
  propLogic0 _ _ Shared03.fact1406 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MetricFan)))
private theorem fact1569 : T0Space (sp76) :=
  propLogic0 _ _ Shared03.fact1453 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact1570 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic1 _ _ fact579 («conditional_rule.closed-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1571 : Nonempty (sp15) := by
  have h3411 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  let : Nonempty TopologyByExample.NatTopScottSpace := h3411
  have h3410 : Nonempty (sp15) := inferInstance
  exact h3410
private theorem fact1572 : ¬(T1Space (sp3)) :=
  have _h3412 : Nonempty (sp15) := condition1571
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact1573 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h3415 : Nonempty (sp15) := condition1571
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact1574 : ¬(T2Space (sp3)) :=
  have _h3418 : Nonempty (sp15) := condition1571
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact1575 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic1 _ _ fact584 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1576 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic1 _ _ fact586 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1577 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic1 _ _ fact588 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1578 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic5 _ _ fact589 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1579 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic27 _ _ _ fact591 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1580 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic1 _ _ fact593 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1581 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic1 _ _ fact595 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1582 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic0 _ _ fact597 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1583 : ¬(CompactSpace (sp3)) :=
  propLogic1 _ _ fact599 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1584 : LocallyCompactSpace (sp3) :=
  propLogic0 _ _ fact601 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1585 : PrespectralSpace (sp3) :=
  propLogic0 _ _ fact603 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1586 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic0 _ _ fact605 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1587 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic1 _ _ fact607 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1588 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h3447 : Nonempty (sp15) := condition1571
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1589 : ¬(Finite (sp3)) :=
  propLogic1 _ _ fact609 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1590 : Countable (sp3) :=
  propLogic0 _ _ fact611 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1591 : FirstCountableTopology (sp3) :=
  propLogic0 _ _ fact613 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1592 : SecondCountableTopology (sp3) :=
  propLogic0 _ _ fact615 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1593 : BaireSpace (sp3) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1594 : T0Space (sp3) :=
  propLogic0 _ _ fact619 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1595 : TopologyByExample.TDSpace (sp19) :=
  propLogic0 _ _ fact620 («conditional_rule.closed-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1596 : Nonempty (sp48) := by
  have h3465 : Nonempty TopologyByExample.KhalimskyLine := condition464
  let : Nonempty TopologyByExample.KhalimskyLine := h3465
  have h3464 : Nonempty (sp48) := inferInstance
  exact h3464
private theorem fact1597 : ¬(T1Space (sp19)) :=
  have _h3466 : Nonempty (sp48) := condition1596
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1598 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h3469 : Nonempty (sp48) := condition1596
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1599 : ¬(T2Space (sp19)) :=
  have _h3472 : Nonempty (sp48) := condition1596
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1600 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic1 _ _ fact583 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1601 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic1 _ _ fact585 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1602 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic1 _ _ fact587 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1603 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic5 _ _ fact624 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1604 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic27 _ _ _ fact590 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1605 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic1 _ _ fact592 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1606 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic1 _ _ fact594 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1607 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic0 _ _ fact596 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1608 : ¬(CompactSpace (sp19)) :=
  propLogic1 _ _ fact598 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1609 : LocallyCompactSpace (sp19) :=
  propLogic0 _ _ fact600 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1610 : PrespectralSpace (sp19) :=
  propLogic0 _ _ fact602 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1611 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic0 _ _ fact604 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1612 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic1 _ _ fact606 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1613 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h3501 : Nonempty (sp48) := condition1596
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1614 : ¬(Finite (sp19)) :=
  propLogic1 _ _ fact626 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1615 : Countable (sp19) :=
  propLogic0 _ _ fact610 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1616 : FirstCountableTopology (sp19) :=
  propLogic0 _ _ fact612 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1617 : SecondCountableTopology (sp19) :=
  propLogic0 _ _ fact614 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1618 : BaireSpace (sp19) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1619 : T0Space (sp19) :=
  propLogic0 _ _ fact618 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1620 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic1 _ _ fact627 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1621 : ¬(T1Space (sp16)) :=
  have _h3518 : Nonempty (sp45) := condition703
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1622 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h3521 : Nonempty (sp45) := condition703
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1623 : ¬(T2Space (sp16)) :=
  have _h3524 : Nonempty (sp45) := condition703
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1624 : TopologyByExample.DSpace (sp16) :=
  propLogic0 _ _ fact631 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1625 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic1 _ _ fact632 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1626 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic1 _ _ fact633 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1627 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic5 _ _ fact634 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1628 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic27 _ _ _ fact635 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1629 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic1 _ _ fact636 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1630 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic1 _ _ fact637 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1631 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic0 _ _ fact638 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1632 : ¬(CompactSpace (sp16)) :=
  propLogic1 _ _ fact639 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1633 : LocallyCompactSpace (sp16) :=
  propLogic0 _ _ fact640 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1634 : PrespectralSpace (sp16) :=
  propLogic0 _ _ fact641 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1635 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic0 _ _ fact642 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1636 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic1 _ _ fact643 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1637 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h3553 : Nonempty (sp45) := condition703
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1638 : ¬(Finite (sp16)) :=
  propLogic1 _ _ fact645 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1639 : Countable (sp16) :=
  propLogic0 _ _ fact646 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1640 : FirstCountableTopology (sp16) :=
  propLogic0 _ _ fact647 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1641 : SecondCountableTopology (sp16) :=
  propLogic0 _ _ fact648 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1642 : BaireSpace (sp16) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1643 : T0Space (sp16) :=
  propLogic0 _ _ fact650 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1644 : TopologyByExample.TDSpace (sp50) :=
  propLogic0 _ _ fact651 («conditional_rule.closed-extension-t-d» (X := (sp78)))
private theorem fact1645 : ¬(T1Space (sp50)) :=
  have _h3570 : Nonempty (sp78) := condition728
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp78)))
private theorem fact1646 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3573 : Nonempty (sp78) := condition728
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp78)))
private theorem fact1647 : ¬(T2Space (sp50)) :=
  have _h3576 : Nonempty (sp78) := condition728
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp78)))
private theorem fact1648 : TopologyByExample.DSpace (sp50) :=
  propLogic0 _ _ fact655 («conditional_rule.closed-extension-d-space» (X := (sp78)))
private theorem fact1649 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic1 _ _ fact656 («conditional_rule.closed-extension-well-filtered» (X := (sp78)))
private theorem fact1650 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic1 _ _ fact657 («conditional_rule.closed-extension-sober» (X := (sp78)))
private theorem fact1651 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic5 _ _ fact658 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp78)))
private theorem fact1652 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic27 _ _ _ fact659 («conditional_rule.closed-extension-scott» (X := (sp78)))
private theorem fact1653 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic1 _ _ fact660 («conditional_rule.closed-extension-b-space» (X := (sp78)))
private theorem fact1654 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic1 _ _ fact661 («conditional_rule.closed-extension-c-space» (X := (sp78)))
private theorem fact1655 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic0 _ _ fact662 («conditional_rule.closed-extension-core-compact» (X := (sp78)))
private theorem fact1656 : ¬(CompactSpace (sp50)) :=
  propLogic1 _ _ fact663 («conditional_rule.closed-extension-compact» (X := (sp78)))
private theorem fact1657 : LocallyCompactSpace (sp50) :=
  propLogic0 _ _ fact664 («conditional_rule.closed-extension-locally-compact» (X := (sp78)))
private theorem fact1658 : PrespectralSpace (sp50) :=
  propLogic0 _ _ fact665 («conditional_rule.closed-extension-compact-open-basis» (X := (sp78)))
private theorem fact1659 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic0 _ _ fact666 («conditional_rule.closed-extension-coherent» (X := (sp78)))
private theorem fact1660 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic1 _ _ fact667 («conditional_rule.closed-extension-noetherian» (X := (sp78)))
private theorem fact1661 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3605 : Nonempty (sp78) := condition728
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp78)))
private theorem fact1662 : ¬(Finite (sp50)) :=
  propLogic1 _ _ fact669 («conditional_rule.closed-extension-finite» (X := (sp78)))
private theorem fact1663 : Countable (sp50) :=
  propLogic0 _ _ fact670 («conditional_rule.closed-extension-countable» (X := (sp78)))
private theorem fact1664 : FirstCountableTopology (sp50) :=
  propLogic0 _ _ fact671 («conditional_rule.closed-extension-first-countable» (X := (sp78)))
private theorem fact1665 : SecondCountableTopology (sp50) :=
  propLogic0 _ _ fact672 («conditional_rule.closed-extension-second-countable» (X := (sp78)))
private theorem fact1666 : BaireSpace (sp50) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp78)))
private theorem fact1667 : T0Space (sp50) :=
  propLogic0 _ _ fact674 («conditional_rule.closed-extension-t0» (X := (sp78)))
private theorem fact1668 : TopologyByExample.DSpace (sp66) :=
  propLogic40 _ _ _ Shared03.fact1015 Shared03.fact1704 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1669 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic40 _ _ _ Shared03.fact1017 Shared02.fact701 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1670 : TopologyByExample.SoberSpace (sp66) :=
  propLogic40 _ _ _ Shared03.fact1016 Shared02.fact698 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1671 : TopologyByExample.ScottTopologySpace (sp66) :=
  propLogic40 _ _ _ Shared02.fact1503 Shared03.fact1881 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1672 : BaireSpace (sp66) :=
  propLogic40 _ _ _ Shared01.fact623 Shared03.fact1852 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1673 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic44 _ _ fact702 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1674 : ¬(T1Space (sp4)) :=
  propLogic12 _ _ fact1673 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1675 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic44 _ _ fact708 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1676 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic2 _ _ fact1675 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp4)))
private theorem fact1677 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp18)))
private theorem fact1678 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp18)) :=
  have _h3642 : Nonempty (sp45) := condition703
  propLogic25 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp45)))
private theorem fact1679 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic42 _ _ fact1678 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp18)))
private theorem fact1680 : ¬(T2Space (sp4)) :=
  propLogic19 _ _ _ fact1677 fact1679 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1681 : TopologyByExample.DSpace (sp4) :=
  propLogic45 _ _ fact707 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1682 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic44 _ _ fact709 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1683 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic42 _ _ fact710 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1684 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic130 _ _ _ fact711 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1685 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic44 _ _ fact712 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1686 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic44 _ _ fact713 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1687 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic45 _ _ fact714 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1688 : CompactSpace (sp4) :=
  propLogic45 _ _ fact715 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1689 : LocallyCompactSpace (sp4) :=
  propLogic45 _ _ fact716 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1690 : PrespectralSpace (sp4) :=
  propLogic45 _ _ fact717 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1691 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic45 _ _ fact718 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1692 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic44 _ _ fact719 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1693 : PreconnectedSpace (sp4) :=
  propLogic4 _ _ fact1677 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1694 : ¬(IndiscreteTopology (sp4)) :=
  propLogic2 _ _ fact1692 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp4)))
private theorem fact1695 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic8 _ _ _ fact1693 fact1694 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1696 : ¬(Finite (sp4)) :=
  propLogic44 _ _ fact721 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1697 : Countable (sp4) :=
  propLogic45 _ _ fact722 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1698 : FirstCountableTopology (sp4) :=
  propLogic45 _ _ fact723 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1699 : SecondCountableTopology (sp4) :=
  propLogic45 _ _ fact724 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1700 : BaireSpace (sp4) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1701 : T0Space (sp4) :=
  propLogic45 _ _ fact726 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1702 : TopologyByExample.TDSpace (sp24) :=
  propLogic45 _ _ fact727 («conditional_rule.closed-extension-t-d» (X := (sp54)))
private theorem fact1703 : TopologyByExample.PathPreconnectedSpace (sp24) :=
  propLogic7 _ («conditional_rule.closed-extension-path-connected» (X := (sp54)))
private theorem fact1704 : PreconnectedSpace (sp24) :=
  propLogic4 _ _ fact1703 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp24)))
private theorem fact1705 : TopologyByExample.HasIsolatedPoint (sp24) :=
  propLogic7 _ («conditional_rule.closed-extension-isolated-point» (X := (sp54)))
private theorem fact1706 : PreconnectedSpace (sp54) :=
  propLogic7 _ («conditional_rule.open-extension-connected» (X := (sp78)))
private theorem fact1707 : ¬(TotallyDisconnectedSpace (sp78)) :=
  propLogic34 _ _ _ Shared03.fact436 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1708 : ¬(TopologyByExample.HasDispersionPoint (sp54)) :=
  propLogic154 _ _ fact1707 («conditional_rule.open-extension-dispersion-point» (X := (sp78)))
private theorem fact1709 : ¬(CompletelyNormalSpace (sp78)) :=
  propLogic34 _ _ _ Shared02.fact557 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1710 : ¬(CompletelyNormalSpace (sp54)) :=
  propLogic1 _ _ fact1709 («conditional_rule.open-extension-completely-normal» (X := (sp78)))
private theorem fact1711 : ¬(TopologyByExample.BiconnectedSpace (sp54)) :=
  propLogic156 _ _ _ _ fact729 fact1708 fact1710 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp54)) (h1 := h1) (h3 := h3))
private theorem fact1712 : ¬(TopologyByExample.BiconnectedSpace (sp24)) :=
  propLogic157 _ _ _ fact1706 fact1711 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp54)))
private theorem fact1713 : ¬(Subsingleton (sp24)) :=
  propLogic12 _ _ fact1712 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp24)))
private theorem fact1714 : ¬(T1Space (sp24)) :=
  propLogic66 _ _ _ _ fact1704 fact1705 fact1713 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp24)))
private theorem fact1715 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic44 _ _ fact733 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1716 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic2 _ _ fact1715 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp24)))
private theorem fact1717 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp54)) :=
  have _h3721 : Nonempty (sp78) := condition728
  propLogic25 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp78)))
private theorem fact1718 : ¬(TopologyByExample.ArcConnectedSpace (sp24)) :=
  propLogic42 _ _ fact1717 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp54)))
private theorem fact1719 : ¬(T2Space (sp24)) :=
  propLogic19 _ _ _ fact1703 fact1718 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp24)))
private theorem fact1720 : TopologyByExample.DSpace (sp24) :=
  propLogic45 _ _ fact732 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1721 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic44 _ _ fact734 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1722 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic42 _ _ fact735 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1723 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic130 _ _ _ fact736 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1724 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic44 _ _ fact737 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1725 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic44 _ _ fact738 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1726 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic45 _ _ fact739 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1727 : CompactSpace (sp24) :=
  propLogic45 _ _ fact740 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1728 : LocallyCompactSpace (sp24) :=
  propLogic45 _ _ fact741 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1729 : PrespectralSpace (sp24) :=
  propLogic45 _ _ fact742 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1730 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic45 _ _ fact743 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1731 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic44 _ _ fact744 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1732 : ¬(IndiscreteTopology (sp24)) :=
  propLogic2 _ _ fact1731 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp24)))
private theorem fact1733 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic8 _ _ _ fact1704 fact1732 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp24)))
private theorem fact1734 : ¬(Finite (sp24)) :=
  propLogic44 _ _ fact746 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1735 : Countable (sp24) :=
  propLogic45 _ _ fact747 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1736 : FirstCountableTopology (sp24) :=
  propLogic45 _ _ fact748 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1737 : SecondCountableTopology (sp24) :=
  propLogic45 _ _ fact749 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1738 : BaireSpace (sp24) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1739 : T0Space (sp24) :=
  propLogic45 _ _ fact751 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1740 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic1 _ _ Shared00.fact1638 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1741 : Nonempty (sp66) := by
  have h3769 : Nonempty TopologyByExample.NatTopScottSpace := condition753
  let : Nonempty TopologyByExample.NatTopScottSpace := h3769
  have h3768 : Nonempty (sp66) := inferInstance
  exact h3768
private theorem fact1742 : ¬(T1Space (sp33)) :=
  have _h3770 : Nonempty (sp66) := condition1741
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact1743 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h3773 : Nonempty (sp66) := condition1741
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact1744 : ¬(T2Space (sp33)) :=
  have _h3776 : Nonempty (sp66) := condition1741
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact1745 : TopologyByExample.DSpace (sp33) :=
  propLogic0 _ _ fact1668 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact1746 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic0 _ _ fact1669 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact1747 : TopologyByExample.SoberSpace (sp33) :=
  propLogic0 _ _ fact1670 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact1748 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic1 _ _ Shared00.fact1623 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact1749 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic0 _ _ fact1671 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact1750 : TopologyByExample.BSpace (sp33) :=
  propLogic0 _ _ Shared00.fact1624 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact1751 : TopologyByExample.CSpace (sp33) :=
  propLogic0 _ _ Shared00.fact1625 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact1752 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic0 _ _ Shared00.fact1630 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact1753 : CompactSpace (sp33) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact1754 : LocallyCompactSpace (sp33) :=
  propLogic0 _ _ Shared00.fact1635 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact1755 : PrespectralSpace (sp33) :=
  propLogic0 _ _ Shared00.fact1629 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact1756 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic0 _ _ Shared00.fact1627 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact1757 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic1 _ _ Shared00.fact1636 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact1758 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h3805 : Nonempty (sp66) := condition1741
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1759 : ¬(Finite (sp33)) :=
  propLogic1 _ _ Shared00.fact1632 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact1760 : Countable (sp33) :=
  propLogic0 _ _ Shared00.fact1631 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact1761 : FirstCountableTopology (sp33) :=
  propLogic0 _ _ Shared00.fact1633 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact1762 : SecondCountableTopology (sp33) :=
  propLogic0 _ _ Shared00.fact1637 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact1763 : BaireSpace (sp33) :=
  propLogic0 _ _ fact1672 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact1764 : T0Space (sp33) :=
  propLogic0 _ _ Shared00.fact1639 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact1765 : TopologyByExample.TDSpace (sp72) :=
  propLogic0 _ _ Shared02.fact699 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1766 : ¬(T1Space (sp72)) :=
  have _h3822 : Nonempty TopologyByExample.KhalimskyLine := condition464
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1767 : ¬(TopologyByExample.KCSpace (sp72)) :=
  have _h3825 : Nonempty TopologyByExample.KhalimskyLine := condition464
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1768 : ¬(T2Space (sp72)) :=
  have _h3828 : Nonempty TopologyByExample.KhalimskyLine := condition464
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1769 : TopologyByExample.DSpace (sp72) :=
  propLogic0 _ _ Shared03.fact1704 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1770 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic0 _ _ Shared02.fact701 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1771 : TopologyByExample.SoberSpace (sp72) :=
  propLogic0 _ _ Shared02.fact698 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1772 : AlexandrovDiscrete (sp72) :=
  propLogic0 _ _ Shared03.fact182 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1773 : TopologyByExample.ScottTopologySpace (sp72) :=
  propLogic0 _ _ Shared03.fact1881 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1774 : TopologyByExample.BSpace (sp72) :=
  propLogic0 _ _ Shared03.fact1564 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1775 : TopologyByExample.CSpace (sp72) :=
  propLogic0 _ _ Shared03.fact1566 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1776 : TopologyByExample.CoreCompactSpace (sp72) :=
  propLogic0 _ _ Shared03.fact184 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1777 : CompactSpace (sp72) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1778 : LocallyCompactSpace (sp72) :=
  propLogic0 _ _ Shared03.fact183 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1779 : PrespectralSpace (sp72) :=
  propLogic0 _ _ Shared03.fact1570 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1780 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic0 _ _ Shared03.fact164 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1781 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic1 _ _ Shared03.fact223 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1782 : ¬(ZeroDimensionalSpace (sp72)) :=
  have _h3857 : Nonempty TopologyByExample.KhalimskyLine := condition464
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1783 : ¬(Finite (sp72)) :=
  propLogic1 _ _ Shared03.fact1574 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1784 : Countable (sp72) :=
  propLogic0 _ _ Shared03.fact196 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1785 : FirstCountableTopology (sp72) :=
  propLogic0 _ _ Shared03.fact1576 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1786 : SecondCountableTopology (sp72) :=
  propLogic0 _ _ Shared03.fact1589 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1787 : BaireSpace (sp72) :=
  propLogic0 _ _ Shared03.fact1852 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1788 : T0Space (sp72) :=
  propLogic0 _ _ Shared03.fact246 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1789 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic68 _ _ _ Shared03.fact1405 Shared03.fact1419 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem fact1790 : TopologyByExample.TDSpace (sp0) :=
  propLogic40 _ _ _ fact803 Shared01.fact586 («conditional_rule.sum-t-d» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1791 : ¬(T1Space (sp0)) :=
  propLogic31 _ _ _ fact806 («conditional_rule.sum-t1» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1792 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic31 _ _ _ fact807 («conditional_rule.sum-kc-space» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1793 : ¬(T2Space (sp0)) :=
  propLogic31 _ _ _ fact808 («conditional_rule.sum-t2» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1794 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic31 _ _ _ fact809 («conditional_rule.sum-d-space» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1795 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic31 _ _ _ fact810 («conditional_rule.sum-well-filtered» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1796 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic31 _ _ _ fact811 («conditional_rule.sum-sober» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1797 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic31 _ _ _ fact812 («conditional_rule.sum-alexandrov» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1798 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic31 _ _ _ fact813 («conditional_rule.sum-scott» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1799 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic31 _ _ _ fact814 («conditional_rule.sum-b-space» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1800 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic31 _ _ _ fact815 («conditional_rule.sum-c-space» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1801 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic40 _ _ _ fact816 Shared03.fact394 («conditional_rule.sum-core-compact» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1802 : ¬(CompactSpace (sp0)) :=
  propLogic31 _ _ _ fact817 («conditional_rule.sum-compact» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1803 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic34 _ _ _ Shared03.fact386 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1804 : ¬(PrespectralSpace (sp0)) :=
  propLogic31 _ _ _ fact819 («conditional_rule.sum-compact-open-basis» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1805 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic31 _ _ _ fact820 («conditional_rule.sum-coherent» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1806 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic31 _ _ _ fact821 («conditional_rule.sum-noetherian» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1807 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic31 _ _ _ fact822 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1808 : ¬(Finite (sp0)) :=
  propLogic31 _ _ _ fact823 («conditional_rule.sum-finite» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1809 : ¬(Countable (sp0)) :=
  propLogic31 _ _ _ fact824 («conditional_rule.sum-countable» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1810 : ¬(FirstCountableTopology (sp0)) :=
  propLogic31 _ _ _ fact825 («conditional_rule.sum-first-countable» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1811 : ¬(SecondCountableTopology (sp0)) :=
  propLogic31 _ _ _ fact826 («conditional_rule.sum-second-countable» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1812 : BaireSpace (sp0) :=
  propLogic40 _ _ _ fact827 Shared03.fact384 («conditional_rule.sum-baire» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1813 : T0Space (sp0) :=
  propLogic40 _ _ _ fact828 Shared03.fact418 («conditional_rule.sum-t0» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1814 : TopologyByExample.TDSpace (sp51) :=
  propLogic83 _ _ _ Shared03.fact1449 Shared03.fact689 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1815 : T1Space (sp51) :=
  propLogic83 _ _ _ Shared03.fact1429 Shared03.fact671 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1816 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic20 _ _ _ Shared03.fact1440 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1817 : ¬(T2Space (sp51)) :=
  propLogic20 _ _ _ Shared03.fact1457 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1818 : TopologyByExample.DSpace (sp51) :=
  propLogic83 _ _ _ Shared03.fact1430 Shared03.fact699 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1819 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic20 _ _ _ Shared03.fact1459 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1820 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic20 _ _ _ Shared03.fact1447 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1821 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic20 _ _ _ Shared00.fact6 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1822 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic20 _ _ _ Shared00.fact36 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1823 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic20 _ _ _ Shared00.fact12 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1824 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic20 _ _ _ Shared00.fact11 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1825 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic83 _ _ _ Shared00.fact25 Shared03.fact695 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1826 : ¬(CompactSpace (sp51)) :=
  propLogic24 _ _ _ Shared03.fact692 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1827 : LocallyCompactSpace (sp51) :=
  propLogic83 _ _ _ Shared00.fact34 Shared03.fact694 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1828 : ¬(PrespectralSpace (sp51)) :=
  propLogic24 _ _ _ Shared03.fact681 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1829 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic20 _ _ _ Shared03.fact1410 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1830 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic20 _ _ _ Shared00.fact35 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1831 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic20 _ _ _ Shared03.fact1462 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1832 : ¬(Finite (sp51)) :=
  propLogic20 _ _ _ Shared00.fact30 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1833 : ¬(Countable (sp51)) :=
  propLogic24 _ _ _ Shared03.fact698 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1834 : FirstCountableTopology (sp51) :=
  propLogic83 _ _ _ Shared03.fact1435 Shared03.fact701 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1835 : ¬(SecondCountableTopology (sp51)) :=
  propLogic24 _ _ _ Shared03.fact704 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1836 : BaireSpace (sp51) :=
  propLogic83 _ _ _ Shared03.fact1403 Shared03.fact688 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1837 : T0Space (sp51) :=
  propLogic83 _ _ _ Shared03.fact1452 Shared03.fact705 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.LongRay)))
private theorem fact1838 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic20 _ _ _ Shared00.fact6 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1839 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic20 _ _ _ Shared00.fact36 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1840 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic20 _ _ _ Shared00.fact12 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1841 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic20 _ _ _ Shared00.fact11 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1842 : ¬(CompactSpace (sp49)) :=
  propLogic24 _ _ _ Shared02.fact722 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1843 : ¬(PrespectralSpace (sp49)) :=
  propLogic24 _ _ _ Shared03.fact1416 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1844 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic20 _ _ _ Shared00.fact35 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1845 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic20 _ _ _ Shared03.fact1462 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1846 : ¬(Finite (sp49)) :=
  propLogic20 _ _ _ Shared00.fact30 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1847 : Countable (sp49) :=
  propLogic83 _ _ _ Shared03.fact1425 Shared03.fact1426 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1848 : SecondCountableTopology (sp49) :=
  propLogic83 _ _ _ Shared03.fact1444 Shared02.fact733 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
private theorem fact1849 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic20 _ _ _ Shared00.fact6 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1850 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic20 _ _ _ Shared00.fact36 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1851 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic20 _ _ _ Shared00.fact12 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1852 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic20 _ _ _ Shared00.fact11 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1853 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic20 _ _ _ Shared00.fact35 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1854 : ¬(Finite (sp21)) :=
  propLogic20 _ _ _ Shared00.fact30 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
private theorem fact1855 : PreirreducibleSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.hyperconnected
private theorem fact1856 : ¬(Subsingleton TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic12 _ _ Shared03.fact720 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1857 : ¬(T1Space TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic66 _ _ _ _ fact1855 Shared03.fact716 fact1856 (fun _ _ _ ↦ «conditional_rule.hyperconnected-t1-sober-implies-subsingleton» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1858 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic12 _ _ fact1857 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1859 : ¬(TopologyByExample.KCSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic2 _ _ fact1858 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1860 : ¬(T2Space TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic8 _ _ _ fact1855 fact1856 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1861 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
  propLogic10 _ _ fact1855 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1862 : ¬(IndiscreteTopology TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic12 _ _ Shared03.fact713 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1863 : ¬(CompletelyRegularSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic17 _ _ _ fact1861 fact1862 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1864 : ¬(ZeroDimensionalSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic12 _ _ fact1863 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1865 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic34 _ _ _ Shared03.fact480 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1866 : ¬(T1Space (sp28)) :=
  propLogic34 _ _ _ Shared03.fact474 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1867 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic34 _ _ _ Shared03.fact476 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1868 : ¬(T2Space (sp28)) :=
  propLogic34 _ _ _ Shared03.fact481 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1869 : TopologyByExample.DSpace (sp28) :=
  propLogic40 _ _ _ Shared03.fact719 Shared03.fact469 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1870 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic40 _ _ _ Shared03.fact718 Shared03.fact455 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1871 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic34 _ _ _ Shared03.fact456 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1872 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic34 _ _ _ Shared03.fact458 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1873 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic40 _ _ _ Shared03.fact721 Shared03.fact478 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1874 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic34 _ _ _ Shared03.fact461 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1875 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic34 _ _ _ Shared03.fact460 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1876 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic34 _ _ _ Shared03.fact466 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1877 : ¬(CompactSpace (sp28)) :=
  propLogic31 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1878 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic34 _ _ _ Shared03.fact459 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1879 : ¬(PrespectralSpace (sp28)) :=
  propLogic34 _ _ _ Shared03.fact465 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1880 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic40 _ _ _ Shared03.fact712 Shared03.fact463 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1881 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic34 _ _ _ Shared03.fact477 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1882 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic34 _ _ _ Shared03.fact483 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1883 : ¬(Finite (sp28)) :=
  propLogic34 _ _ _ Shared03.fact470 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1884 : Countable (sp28) :=
  propLogic40 _ _ _ Shared03.fact715 Shared03.fact467 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1885 : ¬(FirstCountableTopology (sp28)) :=
  propLogic34 _ _ _ Shared03.fact457 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1886 : ¬(SecondCountableTopology (sp28)) :=
  propLogic34 _ _ _ Shared03.fact479 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1887 : BaireSpace (sp28) :=
  propLogic40 _ _ _ Shared03.fact711 Shared03.fact462 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1888 : T0Space (sp28) :=
  propLogic40 _ _ _ Shared03.fact717 Shared03.fact454 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.CountableScottLattice.Space)))
private theorem fact1889 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic20 _ _ _ Shared03.fact725 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1890 : ¬(T1Space (sp39)) :=
  propLogic20 _ _ _ fact1857 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1891 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic20 _ _ _ fact1859 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1892 : ¬(T2Space (sp39)) :=
  propLogic20 _ _ _ fact1860 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1893 : TopologyByExample.DSpace (sp39) :=
  propLogic83 _ _ _ Shared03.fact719 Shared03.fact870 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1894 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic83 _ _ _ Shared03.fact718 Shared02.fact1182 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1895 : TopologyByExample.SoberSpace (sp39) :=
  propLogic83 _ _ _ Shared03.fact716 Shared02.fact1174 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1896 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic20 _ _ _ Shared03.fact708 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1897 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic83 _ _ _ Shared03.fact721 Shared03.fact871 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1898 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic20 _ _ _ Shared03.fact710 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1899 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic20 _ _ _ Shared03.fact709 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1900 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic20 _ _ _ Shared03.fact706 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1901 : ¬(CompactSpace (sp39)) :=
  propLogic20 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1902 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic20 _ _ _ Shared03.fact707 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1903 : ¬(PrespectralSpace (sp39)) :=
  propLogic20 _ _ _ Shared03.fact714 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1904 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic24 _ _ _ Shared03.fact270 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1905 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic20 _ _ _ Shared03.fact723 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1906 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic20 _ _ _ fact1864 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1907 : ¬(Finite (sp39)) :=
  propLogic20 _ _ _ Shared03.fact720 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1908 : Countable (sp39) :=
  propLogic83 _ _ _ Shared03.fact715 Shared03.fact289 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1909 : ¬(FirstCountableTopology (sp39)) :=
  propLogic20 _ _ _ Shared03.fact722 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1910 : ¬(SecondCountableTopology (sp39)) :=
  propLogic20 _ _ _ Shared03.fact724 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1911 : BaireSpace (sp39) :=
  propLogic83 _ _ _ Shared03.fact711 Shared03.fact1648 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1912 : T0Space (sp39) :=
  propLogic83 _ _ _ Shared03.fact717 Shared03.fact321 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) (Y := (TopologyByExample.PosetTwoZeros)))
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
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared02.fact1453, Shared02.fact1459, fact27, fact29, Shared02.fact1448, fact30, fact31, fact34, fact36, fact47, fact49, Shared02.fact1446, fact50, fact54, fact55, fact56, fact61, fact62, fact65, fact70, fact75, fact78, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true Shared02.fact1453) (dec_false Shared02.fact1459) (dec_false fact27) (dec_false fact29) (dec_false Shared02.fact1448) (dec_false fact30) (dec_false fact31) (dec_false fact34) (dec_false fact36) (dec_false fact47) (dec_false fact49) (dec_true Shared02.fact1446) (dec_false fact50) (dec_true fact54) (dec_false fact55) (dec_false fact56) (dec_false fact61) (dec_false fact62) (dec_false fact65) (dec_false fact70) (dec_false fact75) (dec_false fact78) (dec_false fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared02.fact1457, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared03.fact1847, Shared03.fact1850, fact83, fact85, Shared03.fact1840, Shared03.fact1851, Shared03.fact1846, Shared03.fact1831, Shared03.fact1844, Shared03.fact1832, Shared03.fact1833, Shared03.fact1837, Shared03.fact1835, fact87, Shared03.fact1836, Shared03.fact1834, Shared03.fact1843, fact89, Shared03.fact1841, Shared03.fact1838, Shared03.fact1842, Shared03.fact1845, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false Shared03.fact1847) (dec_false Shared03.fact1850) (dec_false fact83) (dec_false fact85) (dec_true Shared03.fact1840) (dec_false Shared03.fact1851) (dec_false Shared03.fact1846) (dec_false Shared03.fact1831) (dec_false Shared03.fact1844) (dec_false Shared03.fact1832) (dec_false Shared03.fact1833) (dec_true Shared03.fact1837) (dec_false Shared03.fact1835) (dec_true fact87) (dec_false Shared03.fact1836) (dec_false Shared03.fact1834) (dec_false Shared03.fact1843) (dec_false fact89) (dec_false Shared03.fact1841) (dec_false Shared03.fact1838) (dec_false Shared03.fact1842) (dec_false Shared03.fact1845) (dec_false fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared03.fact1848, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact92, fact93, fact82, fact84, Shared03.fact1238, Shared03.fact1248, Shared03.fact1245, Shared03.fact1217, Shared03.fact1243, Shared03.fact1218, Shared03.fact1219, Shared03.fact1230, Shared03.fact1225, fact86, Shared03.fact1227, Shared03.fact1221, Shared03.fact1242, fact88, Shared03.fact1239, Shared03.fact1235, Shared03.fact1240, Shared03.fact1244, fact90⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact92) (dec_true fact93) (dec_false fact82) (dec_false fact84) (dec_true Shared03.fact1238) (dec_false Shared03.fact1248) (dec_false Shared03.fact1245) (dec_false Shared03.fact1217) (dec_false Shared03.fact1243) (dec_false Shared03.fact1218) (dec_false Shared03.fact1219) (dec_true Shared03.fact1230) (dec_false Shared03.fact1225) (dec_true fact86) (dec_false Shared03.fact1227) (dec_false Shared03.fact1221) (dec_false Shared03.fact1242) (dec_false fact88) (dec_false Shared03.fact1239) (dec_false Shared03.fact1235) (dec_false Shared03.fact1240) (dec_false Shared03.fact1244) (dec_false fact90)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact1247, realises31⟩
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
theorem witness228 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared02.fact1480, Shared02.fact1484, fact160, fact161, Shared02.fact1471, fact162, fact163, fact164, fact165, fact166, fact167, Shared02.fact1466, fact168, fact169, fact170, fact171, fact172, fact173, fact174, Shared02.fact1470, Shared02.fact1473, Shared02.fact1475, fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises228 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1058817 : Nat).testBit i.val) :=
  Core.mk_realises 1058817 (dec_true Shared02.fact1480) (dec_false Shared02.fact1484) (dec_false fact160) (dec_false fact161) (dec_false Shared02.fact1471) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_true Shared02.fact1466) (dec_false fact168) (dec_true fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false Shared02.fact1470) (dec_true Shared02.fact1473) (dec_false Shared02.fact1475) (dec_false fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow228 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058817 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared02.fact1482, realises228⟩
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
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact1452, Shared02.fact1458, fact26, fact28, Shared02.fact1447, Shared00.fact137, Shared00.fact127, Shared00.fact68, Shared00.fact117, Shared00.fact70, Shared00.fact76, Shared02.fact1445, Shared00.fact84, fact53, Shared00.fact86, Shared00.fact79, Shared00.fact114, fact396, Shared00.fact106, Shared00.fact99, Shared00.fact110, Shared00.fact122, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true Shared02.fact1452) (dec_false Shared02.fact1458) (dec_false fact26) (dec_false fact28) (dec_false Shared02.fact1447) (dec_false Shared00.fact137) (dec_false Shared00.fact127) (dec_false Shared00.fact68) (dec_false Shared00.fact117) (dec_false Shared00.fact70) (dec_false Shared00.fact76) (dec_true Shared02.fact1445) (dec_false Shared00.fact84) (dec_true fact53) (dec_false Shared00.fact86) (dec_false Shared00.fact79) (dec_false Shared00.fact114) (dec_false fact396) (dec_false Shared00.fact106) (dec_false Shared00.fact99) (dec_true Shared00.fact110) (dec_true Shared00.fact122) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact1456, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared02.fact378, Shared02.fact1434, fact397, fact398, Shared02.fact342, Shared02.fact389, Shared02.fact374, Shared02.fact298, Shared02.fact363, Shared02.fact300, Shared02.fact306, Shared02.fact329, Shared02.fact314, fact399, Shared02.fact316, Shared02.fact309, Shared02.fact360, fact400, Shared02.fact346, Shared02.fact335, Shared02.fact355, Shared02.fact367, fact401⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false Shared02.fact378) (dec_false Shared02.fact1434) (dec_false fact397) (dec_false fact398) (dec_true Shared02.fact342) (dec_false Shared02.fact389) (dec_false Shared02.fact374) (dec_false Shared02.fact298) (dec_false Shared02.fact363) (dec_false Shared02.fact300) (dec_false Shared02.fact306) (dec_true Shared02.fact329) (dec_false Shared02.fact314) (dec_true fact399) (dec_false Shared02.fact316) (dec_false Shared02.fact309) (dec_false Shared02.fact360) (dec_false fact400) (dec_false Shared02.fact346) (dec_false Shared02.fact335) (dec_true Shared02.fact355) (dec_true Shared02.fact367) (dec_false fact401)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared02.fact384, realises341⟩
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
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact535, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact535) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_true fact548) (dec_false fact549) (dec_false fact550) (dec_true fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_true fact556) (dec_true fact557) (dec_false fact558)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact559, realises381⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact96, fact95, fact99, fact94, fact102, fact104, fact106, fact564, fact568, fact570, fact569, fact571, fact573, fact567, fact574, fact116, fact577, fact122, fact576, fact125, fact565, fact578, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact96) (dec_true fact95) (dec_true fact99) (dec_true fact94) (dec_true fact102) (dec_true fact104) (dec_true fact106) (dec_false fact564) (dec_false fact568) (dec_false fact570) (dec_false fact569) (dec_false fact571) (dec_false fact573) (dec_false fact567) (dec_false fact574) (dec_true fact116) (dec_false fact577) (dec_false fact122) (dec_false fact576) (dec_true fact125) (dec_true fact565) (dec_true fact578) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact134, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact579, fact580, fact581, fact582, fact584, fact586, fact588, fact589, fact591, fact593, fact595, fact597, fact599, fact601, fact603, fact605, fact607, fact608, fact609, fact611, fact613, fact615, fact617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact584) (dec_false fact586) (dec_false fact588) (dec_false fact589) (dec_false fact591) (dec_false fact593) (dec_false fact595) (dec_true fact597) (dec_false fact599) (dec_true fact601) (dec_true fact603) (dec_true fact605) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact611) (dec_true fact613) (dec_true fact615) (dec_false fact617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact619, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact620, fact621, fact622, fact623, fact583, fact585, fact587, fact624, fact590, fact592, fact594, fact596, fact598, fact600, fact602, fact604, fact606, fact625, fact626, fact610, fact612, fact614, fact616⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact583) (dec_false fact585) (dec_false fact587) (dec_false fact624) (dec_false fact590) (dec_false fact592) (dec_false fact594) (dec_true fact596) (dec_false fact598) (dec_true fact600) (dec_true fact602) (dec_true fact604) (dec_false fact606) (dec_false fact625) (dec_false fact626) (dec_true fact610) (dec_true fact612) (dec_true fact614) (dec_false fact616)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact618, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_true fact638) (dec_false fact639) (dec_true fact640) (dec_true fact641) (dec_true fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_true fact646) (dec_true fact647) (dec_true fact648) (dec_false fact649)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact650, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_true fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_true fact662) (dec_false fact663) (dec_true fact664) (dec_true fact665) (dec_true fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_true fact670) (dec_true fact671) (dec_true fact672) (dec_false fact673)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact674, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_true fact685) (dec_true fact686) (dec_true fact687) (dec_false fact688) (dec_true fact689) (dec_true fact690) (dec_true fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_true fact695) (dec_true fact696) (dec_true fact697) (dec_false fact698)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact699, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact700, Shared00.fact1567, Shared00.fact1556, Shared00.fact1569, Shared00.fact1543, Shared00.fact1570, Shared00.fact1565, fact701, Shared00.fact1562, fact684, Shared00.fact1534, Shared00.fact1541, Shared00.fact1538, Shared00.fact1557, Shared00.fact1540, Shared00.fact1537, Shared00.fact1558, Shared00.fact1574, Shared00.fact1545, Shared00.fact1542, Shared00.fact1547, Shared00.fact1564, Shared00.fact1529⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact700) (dec_false Shared00.fact1567) (dec_false Shared00.fact1556) (dec_false Shared00.fact1569) (dec_false Shared00.fact1543) (dec_false Shared00.fact1570) (dec_false Shared00.fact1565) (dec_true fact701) (dec_true Shared00.fact1562) (dec_true fact684) (dec_true Shared00.fact1534) (dec_true Shared00.fact1541) (dec_false Shared00.fact1538) (dec_true Shared00.fact1557) (dec_true Shared00.fact1540) (dec_true Shared00.fact1537) (dec_false Shared00.fact1558) (dec_false Shared00.fact1574) (dec_false Shared00.fact1545) (dec_true Shared00.fact1542) (dec_true Shared00.fact1547) (dec_true Shared00.fact1564) (dec_false Shared00.fact1529)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared00.fact1566, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact702, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact702) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_true fact714) (dec_true fact715) (dec_true fact716) (dec_true fact717) (dec_true fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_true fact722) (dec_true fact723) (dec_true fact724) (dec_false fact725)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact726, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact727, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact727) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_true fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_true fact739) (dec_true fact740) (dec_true fact741) (dec_true fact742) (dec_true fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747) (dec_true fact748) (dec_true fact749) (dec_false fact750)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact751, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact752, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact752) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_true fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_true fact766) (dec_true fact767) (dec_true fact768) (dec_true fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_true fact773) (dec_true fact774) (dec_true fact775) (dec_false fact776)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact777, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact778, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact778) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_true fact786) (dec_true fact787) (dec_true fact788) (dec_true fact789) (dec_true fact790) (dec_true fact791) (dec_true fact792) (dec_true fact793) (dec_true fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_true fact798) (dec_true fact799) (dec_true fact800) (dec_false fact801)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact802, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact803, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact803) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_true fact816) (dec_false fact817) (dec_true fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_true fact827)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact828, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared00.fact386, Shared00.fact390, Shared00.fact371, Shared00.fact391, Shared00.fact361, Shared00.fact394, Shared00.fact383, Shared00.fact326, Shared00.fact377, Shared00.fact329, Shared00.fact333, Shared00.fact349, Shared00.fact339, fact829, Shared00.fact342, Shared00.fact336, Shared00.fact374, Shared00.fact395, Shared00.fact365, Shared00.fact352, Shared00.fact368, Shared00.fact380, Shared00.fact330⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false Shared00.fact386) (dec_false Shared00.fact390) (dec_false Shared00.fact371) (dec_false Shared00.fact391) (dec_true Shared00.fact361) (dec_false Shared00.fact394) (dec_false Shared00.fact383) (dec_false Shared00.fact326) (dec_false Shared00.fact377) (dec_false Shared00.fact329) (dec_false Shared00.fact333) (dec_true Shared00.fact349) (dec_false Shared00.fact339) (dec_true fact829) (dec_false Shared00.fact342) (dec_false Shared00.fact336) (dec_false Shared00.fact374) (dec_false Shared00.fact395) (dec_false Shared00.fact365) (dec_false Shared00.fact352) (dec_false Shared00.fact368) (dec_false Shared00.fact380) (dec_true Shared00.fact330)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, Shared00.fact389, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_true fact835) (dec_true fact836) (dec_true fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_true fact842) (dec_false fact843) (dec_true fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_true fact853)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact854, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact855, fact857, fact858, fact859, fact861, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact883⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact855) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_true fact861) (dec_true fact863) (dec_true fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_true fact869) (dec_true fact871) (dec_true fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_true fact883)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact884, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889) (dec_true fact890) (dec_true fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_true fact896) (dec_true fact897) (dec_true fact898) (dec_false fact899) (dec_true fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_true fact908)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact909, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨Shared02.fact1451, Shared02.fact1450, fact38, fact910, fact860, fact862, fact51, fact33, fact35, fact46, fact48, Shared02.fact1444, fact870, fact52, fact45, fact900, fact60, fact44, fact64, fact69, fact74, fact77, fact882⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true Shared02.fact1451) (dec_true Shared02.fact1450) (dec_true fact38) (dec_true fact910) (dec_true fact860) (dec_true fact862) (dec_true fact51) (dec_false fact33) (dec_false fact35) (dec_false fact46) (dec_false fact48) (dec_true Shared02.fact1444) (dec_true fact870) (dec_true fact52) (dec_false fact45) (dec_true fact900) (dec_false fact60) (dec_false fact44) (dec_false fact64) (dec_false fact69) (dec_false fact74) (dec_false fact77) (dec_true fact882)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, Shared02.fact1455, realises629⟩
-- 00000000000101000000101: closed-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness756 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises756 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  Core.mk_realises 5253120 (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922) (dec_false fact923) (dec_true fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_true fact931) (dec_false fact932) (dec_true fact933)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow756 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact934, realises756⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact935, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact935) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_true fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_true fact947) (dec_false fact948) (dec_true fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_true fact956) (dec_false fact957) (dec_true fact958)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact959, realises759⟩
-- 00001110000101000000101: sum(long-ray, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness760 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact960, fact961, fact962, fact963, fact964, fact966, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises760 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5253232 : Nat).testBit i.val) :=
  Core.mk_realises 5253232 (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_true fact964) (dec_true fact966) (dec_true fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_true fact973) (dec_false fact974) (dec_true fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_true fact982) (dec_false fact983) (dec_true fact984)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow760 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253232 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact985, realises760⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_true fact990) (dec_true fact991) (dec_true fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_false fact998) (dec_true fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_true fact1006) (dec_false fact1007) (dec_true fact1008)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1009, realises761⟩
-- 00000000000111000000101: closed-extension(open-extension(sum(long-ray, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness768 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1010, fact1012, fact1014, fact1018, fact1011, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1013, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises768 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  Core.mk_realises 5257216 (dec_false fact1010) (dec_false fact1012) (dec_false fact1014) (dec_false fact1018) (dec_false fact1011) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_true fact1025) (dec_true fact1026) (dec_true fact1027) (dec_false fact1028) (dec_false fact1013) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033) (dec_false fact1034) (dec_true fact1035)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow768 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1036, realises768⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_true fact1048) (dec_false fact1049) (dec_true fact1050) (dec_false fact1051) (dec_true fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_true fact1057) (dec_false fact1058) (dec_true fact1059)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1060, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1061, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact1061) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_true fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_true fact1073) (dec_false fact1074) (dec_true fact1075) (dec_false fact1076) (dec_true fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_true fact1082) (dec_false fact1083) (dec_true fact1084)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1085, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_true fact1097) (dec_false fact1098) (dec_true fact1099) (dec_false fact1100) (dec_true fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106) (dec_false fact1107) (dec_true fact1108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1109, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_true fact1114) (dec_true fact1115) (dec_true fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_true fact1121) (dec_false fact1122) (dec_true fact1123) (dec_false fact1124) (dec_true fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_true fact1130) (dec_false fact1131) (dec_true fact1132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1133, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_true fact1138) (dec_true fact1139) (dec_true fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_true fact1145) (dec_false fact1146) (dec_true fact1147) (dec_false fact1148) (dec_true fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_true fact1154) (dec_false fact1155) (dec_true fact1156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1157, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared03.fact689, Shared03.fact671, Shared03.fact676, Shared03.fact670, Shared03.fact699, fact965, fact967, Shared03.fact675, Shared03.fact703, Shared03.fact682, Shared03.fact690, Shared03.fact695, Shared03.fact692, Shared03.fact694, Shared03.fact681, Shared03.fact691, Shared03.fact702, Shared03.fact680, Shared03.fact700, Shared03.fact698, Shared03.fact701, Shared03.fact704, Shared03.fact688⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared03.fact689) (dec_true Shared03.fact671) (dec_true Shared03.fact676) (dec_true Shared03.fact670) (dec_true Shared03.fact699) (dec_true fact965) (dec_true fact967) (dec_false Shared03.fact675) (dec_false Shared03.fact703) (dec_false Shared03.fact682) (dec_false Shared03.fact690) (dec_true Shared03.fact695) (dec_false Shared03.fact692) (dec_true Shared03.fact694) (dec_false Shared03.fact681) (dec_true Shared03.fact691) (dec_false Shared03.fact702) (dec_false Shared03.fact680) (dec_false Shared03.fact700) (dec_false Shared03.fact698) (dec_true Shared03.fact701) (dec_false Shared03.fact704) (dec_true Shared03.fact688)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared03.fact705, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_true fact1162) (dec_true fact1163) (dec_true fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_true fact1169) (dec_true fact1170) (dec_true fact1171) (dec_false fact1172) (dec_true fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_true fact1178) (dec_false fact1179) (dec_true fact1180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1181, realises842⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_true fact1202) (dec_true fact1203) (dec_true fact1204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1205, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_true fact1210) (dec_true fact1211) (dec_true fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_true fact1226) (dec_true fact1227) (dec_true fact1228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1229, realises892⟩
-- 11001110000000000000111: product(metric-fan, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness894 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1230, fact1231, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises894 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  Core.mk_realises 7340147 (dec_true fact1230) (dec_true fact1231) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235) (dec_true fact1236) (dec_true fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_true fact1251) (dec_true fact1252) (dec_true fact1253)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow894 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1254, realises894⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1255, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1255) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_true fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_true fact1278) (dec_true fact1279) (dec_true fact1280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1281, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1282, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1282) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_true fact1289) (dec_true fact1290) (dec_true fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_true fact1306) (dec_true fact1307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1308, realises900⟩
-- 10001110000010000000111: open-extension(product(metric-fan, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness901 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1309, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises901 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7344241 : Nat).testBit i.val) :=
  Core.mk_realises 7344241 (dec_true fact1309) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_true fact1314) (dec_true fact1315) (dec_true fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_true fact1330) (dec_true fact1331) (dec_true fact1332)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow901 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344241 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1333, realises901⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared00.fact131, Shared00.fact135, Shared00.fact113, Shared00.fact136, Shared00.fact103, Shared00.fact138, Shared00.fact128, Shared00.fact69, Shared00.fact118, Shared00.fact71, Shared00.fact77, Shared00.fact94, Shared00.fact85, fact1334, Shared00.fact87, Shared00.fact80, Shared00.fact115, Shared00.fact139, Shared00.fact107, Shared00.fact100, Shared00.fact111, Shared00.fact123, Shared00.fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true Shared00.fact131) (dec_false Shared00.fact135) (dec_false Shared00.fact113) (dec_false Shared00.fact136) (dec_false Shared00.fact103) (dec_false Shared00.fact138) (dec_false Shared00.fact128) (dec_false Shared00.fact69) (dec_false Shared00.fact118) (dec_false Shared00.fact71) (dec_false Shared00.fact77) (dec_true Shared00.fact94) (dec_false Shared00.fact85) (dec_true fact1334) (dec_false Shared00.fact87) (dec_false Shared00.fact80) (dec_false Shared00.fact115) (dec_false Shared00.fact139) (dec_false Shared00.fact107) (dec_false Shared00.fact100) (dec_true Shared00.fact111) (dec_true Shared00.fact123) (dec_true Shared00.fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared00.fact134, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared02.fact379, Shared02.fact386, Shared02.fact359, Shared02.fact387, Shared02.fact343, Shared02.fact390, Shared02.fact375, Shared02.fact299, Shared02.fact364, Shared02.fact301, Shared02.fact307, Shared02.fact330, Shared02.fact315, fact1335, Shared02.fact317, Shared02.fact310, Shared02.fact361, Shared02.fact391, Shared02.fact347, Shared02.fact336, Shared02.fact356, Shared02.fact368, Shared02.fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false Shared02.fact379) (dec_false Shared02.fact386) (dec_false Shared02.fact359) (dec_false Shared02.fact387) (dec_true Shared02.fact343) (dec_false Shared02.fact390) (dec_false Shared02.fact375) (dec_false Shared02.fact299) (dec_false Shared02.fact364) (dec_false Shared02.fact301) (dec_false Shared02.fact307) (dec_true Shared02.fact330) (dec_false Shared02.fact315) (dec_true fact1335) (dec_false Shared02.fact317) (dec_false Shared02.fact310) (dec_false Shared02.fact361) (dec_false Shared02.fact391) (dec_false Shared02.fact347) (dec_false Shared02.fact336) (dec_true Shared02.fact356) (dec_true Shared02.fact368) (dec_true Shared02.fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, Shared02.fact385, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_true fact1341) (dec_true fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_true fact1347) (dec_false fact1348) (dec_true fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_true fact1356) (dec_true fact1357) (dec_true fact1358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1359, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_true fact1364) (dec_true fact1365) (dec_true fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_true fact1371) (dec_false fact1372) (dec_true fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_true fact1380) (dec_true fact1381) (dec_true fact1382)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1383, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared02.fact304, Shared03.fact1236, Shared02.fact705, Shared02.fact707, Shared03.fact1237, Shared02.fact708, Shared02.fact706, Shared02.fact297, Shared02.fact362, Shared02.fact296, Shared02.fact305, Shared03.fact1229, Shared03.fact1224, Shared03.fact1228, Shared03.fact1226, Shared03.fact1220, Shared03.fact1241, Shared02.fact709, Shared02.fact345, Shared03.fact1234, Shared02.fact348, Shared02.fact365, Shared02.fact704⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared02.fact304) (dec_true Shared03.fact1236) (dec_false Shared02.fact705) (dec_false Shared02.fact707) (dec_true Shared03.fact1237) (dec_true Shared02.fact708) (dec_true Shared02.fact706) (dec_false Shared02.fact297) (dec_false Shared02.fact362) (dec_false Shared02.fact296) (dec_false Shared02.fact305) (dec_true Shared03.fact1229) (dec_false Shared03.fact1224) (dec_true Shared03.fact1228) (dec_false Shared03.fact1226) (dec_false Shared03.fact1220) (dec_false Shared03.fact1241) (dec_false Shared02.fact709) (dec_false Shared02.fact345) (dec_false Shared03.fact1234) (dec_true Shared02.fact348) (dec_true Shared02.fact365) (dec_true Shared02.fact704)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared03.fact1246, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1384, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1384) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_true fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_true fact1398) (dec_false fact1399) (dec_true fact1400) (dec_true fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_true fact1407) (dec_true fact1408) (dec_true fact1409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1410, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1411, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1411) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_false fact1424) (dec_true fact1425) (dec_true fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_true fact1433) (dec_true fact1434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1435, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1436, fact1437, fact1438, fact1439, fact1440, fact1442, fact1444, fact1445, fact1447, fact1449, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1464⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_true fact1442) (dec_true fact1444) (dec_false fact1445) (dec_false fact1447) (dec_false fact1449) (dec_false fact1451) (dec_true fact1452) (dec_false fact1453) (dec_true fact1454) (dec_true fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1464)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1465, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1466, fact1467, fact1468, fact1469, fact454, fact1441, fact1443, fact1470, fact1446, fact1448, fact1450, fact462, fact466, fact468, fact470, fact472, fact474, fact1471, fact1472, fact478, fact480, fact482, fact1463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_true fact454) (dec_true fact1441) (dec_true fact1443) (dec_false fact1470) (dec_false fact1446) (dec_false fact1448) (dec_false fact1450) (dec_true fact462) (dec_false fact466) (dec_true fact468) (dec_true fact470) (dec_false fact472) (dec_false fact474) (dec_false fact1471) (dec_false fact1472) (dec_false fact478) (dec_true fact480) (dec_true fact482) (dec_true fact1463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact485, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_true fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1493) (dec_true fact1494) (dec_true fact1495)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1496, realises952⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1497, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1497) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_true fact1510) (dec_false fact1511) (dec_false fact1512) (dec_true fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_true fact1518) (dec_true fact1519) (dec_true fact1520)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1521, realises960⟩
-- 10000000000000000001111: sum(metric-fan, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1016 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1016 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  Core.mk_realises 7864321 (dec_true fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_true fact1541) (dec_true fact1542) (dec_true fact1543) (dec_true fact1544)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1016 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1545, realises1016⟩
-- 10001110000010010001111: open-extension(metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1070 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) := ⟨fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1070 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)) = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  Core.mk_realises 7901297 (dec_true fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_true fact1550) (dec_true fact1551) (dec_true fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_true fact1558) (dec_false fact1559) (dec_false fact1560) (dec_true fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_true fact1565) (dec_true fact1566) (dec_true fact1567) (dec_true fact1568)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1070 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MetricFan)), inferInstance, fact1569, realises1070⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1570, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1570) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_true fact1582) (dec_false fact1583) (dec_true fact1584) (dec_true fact1585) (dec_true fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_true fact1590) (dec_true fact1591) (dec_true fact1592) (dec_true fact1593)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1594, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1595, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1595) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_true fact1607) (dec_false fact1608) (dec_true fact1609) (dec_true fact1610) (dec_true fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_true fact1615) (dec_true fact1616) (dec_true fact1617) (dec_true fact1618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1619, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_true fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_true fact1631) (dec_false fact1632) (dec_true fact1633) (dec_true fact1634) (dec_true fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_true fact1639) (dec_true fact1640) (dec_true fact1641) (dec_true fact1642)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1643, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_true fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_true fact1655) (dec_false fact1656) (dec_true fact1657) (dec_true fact1658) (dec_true fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_true fact1663) (dec_true fact1664) (dec_true fact1665) (dec_true fact1666)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1667, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared00.fact1638, Shared00.fact1640, Shared00.fact1634, Shared00.fact1641, fact1668, fact1669, fact1670, Shared00.fact1623, fact1671, Shared00.fact1624, Shared00.fact1625, Shared00.fact1630, Shared00.fact1628, Shared00.fact1635, Shared00.fact1629, Shared00.fact1627, Shared00.fact1636, Shared00.fact1642, Shared00.fact1632, Shared00.fact1631, Shared00.fact1633, Shared00.fact1637, fact1672⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared00.fact1638) (dec_false Shared00.fact1640) (dec_false Shared00.fact1634) (dec_false Shared00.fact1641) (dec_true fact1668) (dec_true fact1669) (dec_true fact1670) (dec_false Shared00.fact1623) (dec_true fact1671) (dec_true Shared00.fact1624) (dec_true Shared00.fact1625) (dec_true Shared00.fact1630) (dec_false Shared00.fact1628) (dec_true Shared00.fact1635) (dec_true Shared00.fact1629) (dec_true Shared00.fact1627) (dec_false Shared00.fact1636) (dec_false Shared00.fact1642) (dec_false Shared00.fact1632) (dec_true Shared00.fact1631) (dec_true Shared00.fact1633) (dec_true Shared00.fact1637) (dec_true fact1672)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared00.fact1639, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared02.fact699, Shared03.fact1583, Shared03.fact1585, Shared03.fact1594, Shared03.fact1704, Shared02.fact701, Shared02.fact698, Shared03.fact182, Shared03.fact1881, Shared03.fact1564, Shared03.fact1566, Shared03.fact184, Shared03.fact174, Shared03.fact183, Shared03.fact1570, Shared03.fact164, Shared03.fact223, Shared03.fact1598, Shared03.fact1574, Shared03.fact196, Shared03.fact1576, Shared03.fact1589, Shared03.fact1852⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared02.fact699) (dec_false Shared03.fact1583) (dec_false Shared03.fact1585) (dec_false Shared03.fact1594) (dec_true Shared03.fact1704) (dec_true Shared02.fact701) (dec_true Shared02.fact698) (dec_true Shared03.fact182) (dec_true Shared03.fact1881) (dec_true Shared03.fact1564) (dec_true Shared03.fact1566) (dec_true Shared03.fact184) (dec_false Shared03.fact174) (dec_true Shared03.fact183) (dec_true Shared03.fact1570) (dec_true Shared03.fact164) (dec_false Shared03.fact223) (dec_false Shared03.fact1598) (dec_false Shared03.fact1574) (dec_true Shared03.fact196) (dec_true Shared03.fact1576) (dec_true Shared03.fact1589) (dec_true Shared03.fact1852)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact246, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1673, fact1674, fact1676, fact1680, fact1681, fact1675, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1673) (dec_false fact1674) (dec_false fact1676) (dec_false fact1680) (dec_true fact1681) (dec_false fact1675) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_true fact1687) (dec_true fact1688) (dec_true fact1689) (dec_true fact1690) (dec_true fact1691) (dec_false fact1692) (dec_false fact1695) (dec_false fact1696) (dec_true fact1697) (dec_true fact1698) (dec_true fact1699) (dec_true fact1700)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1701, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1702, fact1714, fact1716, fact1719, fact1720, fact1715, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1702) (dec_false fact1714) (dec_false fact1716) (dec_false fact1719) (dec_true fact1720) (dec_false fact1715) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_true fact1726) (dec_true fact1727) (dec_true fact1728) (dec_true fact1729) (dec_true fact1730) (dec_false fact1731) (dec_false fact1733) (dec_false fact1734) (dec_true fact1735) (dec_true fact1736) (dec_true fact1737) (dec_true fact1738)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1739, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1740, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1740) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_true fact1745) (dec_true fact1746) (dec_true fact1747) (dec_false fact1748) (dec_true fact1749) (dec_true fact1750) (dec_true fact1751) (dec_true fact1752) (dec_true fact1753) (dec_true fact1754) (dec_true fact1755) (dec_true fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_true fact1760) (dec_true fact1761) (dec_true fact1762) (dec_true fact1763)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1764, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1765) (dec_false fact1766) (dec_false fact1767) (dec_false fact1768) (dec_true fact1769) (dec_true fact1770) (dec_true fact1771) (dec_true fact1772) (dec_true fact1773) (dec_true fact1774) (dec_true fact1775) (dec_true fact1776) (dec_true fact1777) (dec_true fact1778) (dec_true fact1779) (dec_true fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_true fact1784) (dec_true fact1785) (dec_true fact1786) (dec_true fact1787)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1788, realises1098⟩
-- 11111110000000010101111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1111 : (TopologyByExample.TDSpace TopologyByExample.MetricFan) ∧ (T1Space TopologyByExample.MetricFan) ∧ (TopologyByExample.KCSpace TopologyByExample.MetricFan) ∧ (T2Space TopologyByExample.MetricFan) ∧ (TopologyByExample.DSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.SoberSpace TopologyByExample.MetricFan) ∧ (¬(AlexandrovDiscrete TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (¬(PrespectralSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MetricFan) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MetricFan)) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (¬(Finite TopologyByExample.MetricFan)) ∧ (Countable TopologyByExample.MetricFan) ∧ (FirstCountableTopology TopologyByExample.MetricFan) ∧ (SecondCountableTopology TopologyByExample.MetricFan) ∧ (BaireSpace TopologyByExample.MetricFan) := ⟨Shared03.fact1473, Shared03.fact1431, Shared02.fact719, Shared03.fact1420, Shared03.fact1467, Shared02.fact736, Shared03.fact1421, Shared02.fact711, Shared02.fact732, Shared02.fact714, Shared02.fact713, Shared03.fact1422, Shared02.fact722, Shared03.fact1415, Shared03.fact1416, Shared02.fact720, Shared02.fact731, fact1789, Shared02.fact729, Shared03.fact1426, Shared03.fact1436, Shared02.fact733, Shared03.fact1406⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1111 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  Core.mk_realises 8028287 (dec_true Shared03.fact1473) (dec_true Shared03.fact1431) (dec_true Shared02.fact719) (dec_true Shared03.fact1420) (dec_true Shared03.fact1467) (dec_true Shared02.fact736) (dec_true Shared03.fact1421) (dec_false Shared02.fact711) (dec_false Shared02.fact732) (dec_false Shared02.fact714) (dec_false Shared02.fact713) (dec_false Shared03.fact1422) (dec_false Shared02.fact722) (dec_false Shared03.fact1415) (dec_false Shared03.fact1416) (dec_true Shared02.fact720) (dec_false Shared02.fact731) (dec_true fact1789) (dec_false Shared02.fact729) (dec_true Shared03.fact1426) (dec_true Shared03.fact1436) (dec_true Shared02.fact733) (dec_true Shared03.fact1406)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, Shared03.fact1453, realises1111⟩
-- 10000000000100000000001: sum(closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov))), duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1197 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1197 : Core.studyRow ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4196353 : Nat).testBit i.val) :=
  Core.mk_realises 4196353 (dec_true fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_false fact1798) (dec_false fact1799) (dec_false fact1800) (dec_true fact1801) (dec_false fact1802) (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_false fact1809) (dec_false fact1810) (dec_false fact1811) (dec_true fact1812)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1813, realises1197⟩
-- 11001000000101000000101: sum(alexandroff-duplicate(cofinite-naturals), long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1241 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay))) := ⟨fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1241 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)) = (fun i ↦ (5253139 : Nat).testBit i.val) :=
  Core.mk_realises 5253139 (dec_true fact1814) (dec_true fact1815) (dec_false fact1816) (dec_false fact1817) (dec_true fact1818) (dec_false fact1819) (dec_false fact1820) (dec_false fact1821) (dec_false fact1822) (dec_false fact1823) (dec_false fact1824) (dec_true fact1825) (dec_false fact1826) (dec_true fact1827) (dec_false fact1828) (dec_false fact1829) (dec_false fact1830) (dec_false fact1831) (dec_false fact1832) (dec_false fact1833) (dec_true fact1834) (dec_false fact1835) (dec_true fact1836)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1241 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253139 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.LongRay)), inferInstance, fact1837, realises1241⟩
-- 11001000000000000001111: sum(alexandroff-duplicate(cofinite-naturals), metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1244 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) := ⟨Shared03.fact1474, Shared03.fact1476, Shared03.fact1470, Shared03.fact1477, Shared03.fact1468, Shared03.fact1478, Shared03.fact1472, fact1838, fact1839, fact1840, fact1841, Shared03.fact1466, fact1842, Shared03.fact1471, fact1843, Shared03.fact1465, fact1844, fact1845, fact1846, fact1847, Shared03.fact1469, fact1848, Shared03.fact1464⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1244 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (7864339 : Nat).testBit i.val) :=
  Core.mk_realises 7864339 (dec_true Shared03.fact1474) (dec_true Shared03.fact1476) (dec_false Shared03.fact1470) (dec_false Shared03.fact1477) (dec_true Shared03.fact1468) (dec_false Shared03.fact1478) (dec_false Shared03.fact1472) (dec_false fact1838) (dec_false fact1839) (dec_false fact1840) (dec_false fact1841) (dec_false Shared03.fact1466) (dec_false fact1842) (dec_false Shared03.fact1471) (dec_false fact1843) (dec_false Shared03.fact1465) (dec_false fact1844) (dec_false fact1845) (dec_false fact1846) (dec_true fact1847) (dec_true Shared03.fact1469) (dec_true fact1848) (dec_true Shared03.fact1464)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1244 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864339 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)), inferInstance, Shared03.fact1475, realises1244⟩
-- 11001000000010000001111: sum(alexandroff-duplicate(cofinite-naturals), cofinite-point(metric-fan))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1245 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) := ⟨Shared03.fact1451, Shared03.fact1456, Shared03.fact1441, Shared03.fact1458, Shared03.fact1434, Shared03.fact1460, Shared03.fact1448, fact1849, fact1850, fact1851, fact1852, Shared03.fact1424, Shared03.fact1414, Shared03.fact1443, Shared03.fact1418, Shared03.fact1411, fact1853, Shared03.fact1463, fact1854, Shared03.fact1428, Shared03.fact1438, Shared03.fact1446, Shared03.fact1408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1245 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) = (fun i ↦ (7868435 : Nat).testBit i.val) :=
  Core.mk_realises 7868435 (dec_true Shared03.fact1451) (dec_true Shared03.fact1456) (dec_false Shared03.fact1441) (dec_false Shared03.fact1458) (dec_true Shared03.fact1434) (dec_false Shared03.fact1460) (dec_false Shared03.fact1448) (dec_false fact1849) (dec_false fact1850) (dec_false fact1851) (dec_false fact1852) (dec_false Shared03.fact1424) (dec_true Shared03.fact1414) (dec_false Shared03.fact1443) (dec_false Shared03.fact1418) (dec_false Shared03.fact1411) (dec_false fact1853) (dec_false Shared03.fact1463) (dec_false fact1854) (dec_true Shared03.fact1428) (dec_true Shared03.fact1438) (dec_true Shared03.fact1446) (dec_true Shared03.fact1408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1245 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868435 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))), inferInstance, Shared03.fact1455, realises1245⟩
-- 00001110100000010001001: many-chains-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1323 : (¬(TopologyByExample.TDSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(T1Space TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(T2Space TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (TopologyByExample.DSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ∧ (TopologyByExample.SoberSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ∧ (¬(AlexandrovDiscrete TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ∧ (¬(TopologyByExample.BSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(CompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(LocallyCompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(PrespectralSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(Finite TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (Countable TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ∧ (¬(FirstCountableTopology TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(SecondCountableTopology TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (BaireSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) := ⟨Shared03.fact725, fact1857, fact1859, fact1860, Shared03.fact719, Shared03.fact718, Shared03.fact716, Shared03.fact708, Shared03.fact721, Shared03.fact710, Shared03.fact709, Shared03.fact706, Shared03.fact713, Shared03.fact707, Shared03.fact714, Shared03.fact712, Shared03.fact723, fact1864, Shared03.fact720, Shared03.fact715, Shared03.fact722, Shared03.fact724, Shared03.fact711⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1323 : Core.studyRow (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) = (fun i ↦ (4751728 : Nat).testBit i.val) :=
  Core.mk_realises 4751728 (dec_false Shared03.fact725) (dec_false fact1857) (dec_false fact1859) (dec_false fact1860) (dec_true Shared03.fact719) (dec_true Shared03.fact718) (dec_true Shared03.fact716) (dec_false Shared03.fact708) (dec_true Shared03.fact721) (dec_false Shared03.fact710) (dec_false Shared03.fact709) (dec_false Shared03.fact706) (dec_false Shared03.fact713) (dec_false Shared03.fact707) (dec_false Shared03.fact714) (dec_true Shared03.fact712) (dec_false Shared03.fact723) (dec_false fact1864) (dec_false Shared03.fact720) (dec_true Shared03.fact715) (dec_false Shared03.fact722) (dec_false Shared03.fact724) (dec_true Shared03.fact711)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1323 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop), inferInstance, Shared03.fact717, realises1323⟩
-- 00001100100000010001001: sum(many-chains-top-scott, countable-scott-lattice)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1403 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T1Space ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(T2Space ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(Finite ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (Countable ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)))) ∧ (BaireSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space))) := ⟨fact1865, fact1866, fact1867, fact1868, fact1869, fact1870, fact1871, fact1872, fact1873, fact1874, fact1875, fact1876, fact1877, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883, fact1884, fact1885, fact1886, fact1887⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1403 : Core.studyRow ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)) = (fun i ↦ (4751664 : Nat).testBit i.val) :=
  Core.mk_realises 4751664 (dec_false fact1865) (dec_false fact1866) (dec_false fact1867) (dec_false fact1868) (dec_true fact1869) (dec_true fact1870) (dec_false fact1871) (dec_false fact1872) (dec_true fact1873) (dec_false fact1874) (dec_false fact1875) (dec_false fact1876) (dec_false fact1877) (dec_false fact1878) (dec_false fact1879) (dec_true fact1880) (dec_false fact1881) (dec_false fact1882) (dec_false fact1883) (dec_true fact1884) (dec_false fact1885) (dec_false fact1886) (dec_true fact1887)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1403 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.CountableScottLattice.Space)), inferInstance, fact1888, realises1403⟩
-- 00001110100000000001001: sum(many-chains-top-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1408 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (BaireSpace ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact1889, fact1890, fact1891, fact1892, fact1893, fact1894, fact1895, fact1896, fact1897, fact1898, fact1899, fact1900, fact1901, fact1902, fact1903, fact1904, fact1905, fact1906, fact1907, fact1908, fact1909, fact1910, fact1911⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1408 : Core.studyRow ((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (4718960 : Nat).testBit i.val) :=
  Core.mk_realises 4718960 (dec_false fact1889) (dec_false fact1890) (dec_false fact1891) (dec_false fact1892) (dec_true fact1893) (dec_true fact1894) (dec_true fact1895) (dec_false fact1896) (dec_true fact1897) (dec_false fact1898) (dec_false fact1899) (dec_false fact1900) (dec_false fact1901) (dec_false fact1902) (dec_false fact1903) (dec_false fact1904) (dec_false fact1905) (dec_false fact1906) (dec_false fact1907) (dec_true fact1908) (dec_false fact1909) (dec_false fact1910) (dec_true fact1911)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1408 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718960 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1912, realises1408⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
