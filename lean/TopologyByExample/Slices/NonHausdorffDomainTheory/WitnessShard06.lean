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
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp31 := (TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp33 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp34 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp35 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp38 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp39 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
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
private noncomputable abbrev sp58 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp59 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp60 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp61 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp63 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp64 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp65 := TopologyByExample.ClosedExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp67 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := (TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp69 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp70 := TopologyByExample.LineWithOrigins Bool
private theorem fact0 : TopologyByExample.TDSpace (sp12) :=
  propLogic55 _ _ _ Shared00.fact342 Shared03.fact515 («conditional_rule.sum-t-d» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp12)) :=
  propLogic35 _ _ _ Shared03.fact492 («conditional_rule.sum-t1» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic26 _ _ _ Shared00.fact357 («conditional_rule.sum-kc-space» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp12)) :=
  propLogic26 _ _ _ Shared00.fact361 («conditional_rule.sum-t2» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp12) :=
  propLogic55 _ _ _ Shared02.fact1232 Shared03.fact483 («conditional_rule.sum-d-space» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic3 _ _ Shared00.fact359 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp70)))
private theorem fact6 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic55 _ _ _ fact5 Shared03.fact519 («conditional_rule.sum-well-filtered» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic35 _ _ _ Shared03.fact514 («conditional_rule.sum-sober» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic26 _ _ _ Shared00.fact338 («conditional_rule.sum-alexandrov» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic26 _ _ _ Shared00.fact358 («conditional_rule.sum-scott» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic26 _ _ _ Shared00.fact337 («conditional_rule.sum-b-space» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic26 _ _ _ Shared00.fact343 («conditional_rule.sum-c-space» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic35 _ _ _ Shared03.fact480 («conditional_rule.sum-core-compact» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(CompactSpace (sp12)) :=
  propLogic26 _ _ _ Shared00.fact347 («conditional_rule.sum-compact» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic35 _ _ _ Shared03.fact495 («conditional_rule.sum-locally-compact» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(PrespectralSpace (sp12)) :=
  propLogic26 _ _ _ Shared00.fact336 («conditional_rule.sum-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic26 _ _ _ Shared00.fact344 («conditional_rule.sum-coherent» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic26 _ _ _ Shared00.fact355 («conditional_rule.sum-noetherian» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic26 _ _ _ Shared00.fact362 («conditional_rule.sum-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Finite (sp12)) :=
  propLogic26 _ _ _ Shared00.fact356 («conditional_rule.sum-finite» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(Countable (sp12)) :=
  propLogic26 _ _ _ Shared00.fact353 («conditional_rule.sum-countable» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(FirstCountableTopology (sp12)) :=
  propLogic35 _ _ _ Shared03.fact489 («conditional_rule.sum-first-countable» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(SecondCountableTopology (sp12)) :=
  propLogic35 _ _ _ Shared03.fact512 («conditional_rule.sum-second-countable» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : ¬(BaireSpace (sp12)) :=
  propLogic35 _ _ _ Shared03.fact464 («conditional_rule.sum-baire» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact24 : T0Space (sp12) :=
  propLogic55 _ _ _ Shared02.fact1237 Shared03.fact517 («conditional_rule.sum-t0» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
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
    have h55 : T2Space TopologyByExample.OpenLongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact25 h56
    exact h55
private theorem fact27 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact28 : T1Space (sp69) :=
  propLogic19 _ _ fact27 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact29 : TopologyByExample.TDSpace (sp69) :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp69)))
private theorem fact30 : TopologyByExample.TDSpace (sp52) :=
  propLogic18 _ _ _ Shared00.fact342 Shared03.fact714 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact31 : TopologyByExample.TDSpace (sp23) :=
  propLogic32 _ _ _ fact29 fact30 («conditional_rule.sum-t-d» (X := (sp69)) (Y := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition32 : Nonempty (sp70) := by
  have h66 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h66
  have h67 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h66
    exact (inferInstance))
  let : Nonempty Bool := h67
  have h65 : Nonempty (sp70) := (by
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
  have _h68 : Nonempty (sp70) := condition32
  have _h70 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic35 _ _ _ Shared03.fact889 («conditional_rule.product-t1» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact35 : ¬(T1Space (sp23)) :=
  propLogic27 _ _ _ fact34 («conditional_rule.sum-t1» (X := (sp69)) (Y := (sp52)))
private theorem fact36 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h75 : Nonempty (sp70) := condition32
  have _h76 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic60 _ _ _ Shared00.fact357 («conditional_rule.product-kc-space-factors» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact37 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic27 _ _ _ fact36 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := (sp52)))
private theorem fact38 : ¬(T2Space (sp52)) :=
  have _h81 : Nonempty (sp70) := condition32
  have _h82 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic26 _ _ _ Shared00.fact361 («conditional_rule.product-t2» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact39 : ¬(T2Space (sp23)) :=
  propLogic27 _ _ _ fact38 («conditional_rule.sum-t2» (X := (sp69)) (Y := (sp52)))
private theorem fact40 : ¬(TopologyByExample.DSpace (sp52)) :=
  have _h87 : Nonempty (sp70) := condition32
  have _h88 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic35 _ _ _ Shared03.fact171 («conditional_rule.product-d-space» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact41 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic27 _ _ _ fact40 («conditional_rule.sum-d-space» (X := (sp69)) (Y := (sp52)))
private theorem fact42 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  have _h93 : Nonempty (sp70) := condition32
  have _h94 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic65 _ _ _ _ _ Shared03.fact883 («conditional_rule.product-well-filtered-transfers» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact43 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic27 _ _ _ fact42 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := (sp52)))
private theorem fact44 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  have _h99 : Nonempty (sp70) := condition32
  have _h100 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic35 _ _ _ Shared03.fact884 («conditional_rule.product-sober» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact45 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic27 _ _ _ fact44 («conditional_rule.sum-sober» (X := (sp69)) (Y := (sp52)))
private theorem fact46 : ¬(LocallyPathConnectedSpace (sp69)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact47 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic1 _ _ fact46 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp69)))
private theorem fact48 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic31 _ _ _ fact47 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := (sp52)))
private theorem fact49 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic11 _ _ _ fact29 fact47 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp69)))
private theorem fact50 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic31 _ _ _ fact49 («conditional_rule.sum-scott» (X := (sp69)) (Y := (sp52)))
private theorem fact51 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact52 : TopologyByExample.KCSpace (sp69) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ fact26 fact51 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact53 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact54 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact55 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact56 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact57 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic46 _ _ _ fact54 fact56 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact58 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic15 _ _ fact57 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact59 : ¬(PrespectralSpace (sp69)) :=
  propLogic5 _ _ _ fact52 fact58 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp69)))
private theorem fact60 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic1 _ _ fact59 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp69)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic31 _ _ _ fact60 («conditional_rule.sum-b-space» (X := (sp69)) (Y := (sp52)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic11 _ _ _ fact29 fact47 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp69)))
private theorem fact63 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic31 _ _ _ fact62 («conditional_rule.sum-c-space» (X := (sp69)) (Y := (sp52)))
private theorem fact64 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
private theorem fact65 : RegularSpace (sp69) :=
  propLogic102 _ _ _ _ fact26 fact64 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
private theorem fact66 : CompactSpace (sp69) :=
  propLogic12 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact67 : WeaklyLocallyCompactSpace (sp69) :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp69)))
private theorem fact68 : LocallyCompactSpace (sp69) :=
  propLogic18 _ _ _ fact65 fact67 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp69)))
private theorem fact69 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp69)))
private theorem fact70 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic18 _ _ _ Shared02.fact1224 Shared03.fact158 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact71 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic32 _ _ _ fact69 fact70 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := (sp52)))
private theorem fact72 : ¬(CompactSpace (sp52)) :=
  have _h147 : Nonempty (sp70) := condition32
  have _h148 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic26 _ _ _ Shared00.fact347 («conditional_rule.product-compact» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact73 : ¬(CompactSpace (sp23)) :=
  propLogic27 _ _ _ fact72 («conditional_rule.sum-compact» (X := (sp69)) (Y := (sp52)))
private theorem fact74 : LocallyCompactSpace (sp52) :=
  propLogic18 _ _ _ Shared02.fact1223 Shared03.fact157 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact75 : LocallyCompactSpace (sp23) :=
  propLogic32 _ _ _ fact68 fact74 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := (sp52)))
private theorem fact76 : ¬(PrespectralSpace (sp23)) :=
  propLogic31 _ _ _ fact59 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := (sp52)))
private theorem fact77 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h159 : Nonempty (sp70) := condition32
  have _h160 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic62 _ _ _ _ _ Shared00.fact344 («conditional_rule.product-coherent-transfers» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact78 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic27 _ _ _ fact77 («conditional_rule.sum-coherent» (X := (sp69)) (Y := (sp52)))
private theorem fact79 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact80 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact81 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact82 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic15 _ _ fact81 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact83 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic31 _ _ _ fact82 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := (sp52)))
private theorem fact84 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic31 _ _ _ fact58 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := (sp52)))
private theorem fact85 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact86 : ¬(Finite (sp69)) :=
  propLogic16 _ _ fact85 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact87 : ¬(Finite (sp23)) :=
  propLogic31 _ _ _ fact86 («conditional_rule.sum-finite» (X := (sp69)) (Y := (sp52)))
private theorem fact88 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact89 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact90 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact89 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact91 : ¬(Countable (sp69)) :=
  propLogic16 _ _ fact90 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact92 : ¬(Countable (sp23)) :=
  propLogic31 _ _ _ fact91 («conditional_rule.sum-countable» (X := (sp69)) (Y := (sp52)))
private theorem fact93 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact94 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact95 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic77 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact96 : ¬(FirstCountableTopology (sp69)) :=
  propLogic117 _ _ _ fact27 fact95 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact97 : ¬(FirstCountableTopology (sp23)) :=
  propLogic31 _ _ _ fact96 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := (sp52)))
private theorem fact98 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact89 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact99 : ¬(SecondCountableTopology (sp69)) :=
  propLogic15 _ _ fact98 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact100 : ¬(SecondCountableTopology (sp23)) :=
  propLogic31 _ _ _ fact99 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := (sp52)))
private theorem fact101 : ¬(BaireSpace (sp52)) :=
  have _h201 : Nonempty (sp70) := condition32
  have _h202 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic64 _ _ _ _ _ _ _ Shared03.fact674 («conditional_rule.product-baire-transfers» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact102 : ¬(BaireSpace (sp23)) :=
  propLogic27 _ _ _ fact101 («conditional_rule.sum-baire» (X := (sp69)) (Y := (sp52)))
private theorem fact103 : T0Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact104 : T0Space (sp69) :=
  propLogic19 _ _ fact103 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact105 : T0Space (sp52) :=
  propLogic18 _ _ _ Shared02.fact1237 Shared03.fact217 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact106 : T0Space (sp23) :=
  propLogic32 _ _ _ fact104 fact105 («conditional_rule.sum-t0» (X := (sp69)) (Y := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition107 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h216 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h216
private theorem fact108 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h215 : Nonempty (sp70) := condition32
  have _h217 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic72 _ _ _ Shared03.fact612 («conditional_rule.product-kc-space-factors» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact109 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic28 _ _ _ fact108 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact110 : ¬(T2Space (sp44)) :=
  have _h222 : Nonempty (sp70) := condition32
  have _h223 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic27 _ _ _ Shared03.fact622 («conditional_rule.product-t2» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : ¬(T2Space (sp20)) :=
  propLogic28 _ _ _ fact110 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact112 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  have _h228 : Nonempty (sp70) := condition32
  have _h229 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic73 _ _ _ _ _ Shared03.fact205 («conditional_rule.product-well-filtered-transfers» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact113 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic28 _ _ _ fact112 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact114 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  have _h234 : Nonempty (sp70) := condition32
  have _h235 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic27 _ _ _ Shared03.fact206 («conditional_rule.product-sober» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact115 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic28 _ _ _ fact114 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact116 : ¬(AlexandrovDiscrete (sp44)) :=
  have _h240 : Nonempty (sp70) := condition32
  have _h241 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic27 _ _ _ Shared03.fact628 («conditional_rule.product-alexandrov» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact117 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic28 _ _ _ fact116 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact118 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  have _h246 : Nonempty (sp70) := condition32
  have _h247 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic73 _ _ _ _ _ Shared03.fact195 («conditional_rule.product-scott-transfers» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact119 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic28 _ _ _ fact118 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact120 : ¬(TopologyByExample.BSpace (sp44)) :=
  have _h252 : Nonempty (sp70) := condition32
  have _h253 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic27 _ _ _ Shared03.fact118 («conditional_rule.product-b-space» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact121 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic28 _ _ _ fact120 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact122 : ¬(TopologyByExample.CSpace (sp44)) :=
  have _h258 : Nonempty (sp70) := condition32
  have _h259 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic27 _ _ _ Shared03.fact117 («conditional_rule.product-c-space» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact123 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic28 _ _ _ fact122 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact124 : ¬(CompactSpace (sp44)) :=
  have _h264 : Nonempty (sp70) := condition32
  have _h265 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic31 _ _ _ Shared00.fact347 («conditional_rule.product-compact» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : ¬(CompactSpace (sp20)) :=
  propLogic28 _ _ _ fact124 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact126 : LocallyCompactSpace (sp44) :=
  propLogic40 _ _ _ Shared02.fact1223 Shared03.fact154 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact127 : LocallyCompactSpace (sp20) :=
  propLogic33 _ _ _ Shared03.fact797 fact126 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact128 : ¬(PrespectralSpace (sp44)) :=
  have _h274 : Nonempty (sp70) := condition32
  have _h275 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic31 _ _ _ Shared00.fact336 («conditional_rule.product-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact129 : ¬(PrespectralSpace (sp20)) :=
  propLogic28 _ _ _ fact128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact130 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  have _h280 : Nonempty (sp70) := condition32
  have _h281 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic71 _ _ _ _ _ Shared00.fact344 («conditional_rule.product-coherent-transfers» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic28 _ _ _ fact130 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact132 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  have _h286 : Nonempty (sp70) := condition32
  have _h287 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic31 _ _ _ Shared00.fact355 («conditional_rule.product-noetherian» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact133 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic28 _ _ _ fact132 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact134 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h292 : Nonempty (sp70) := condition32
  have _h293 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic27 _ _ _ Shared03.fact626 («conditional_rule.product-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic28 _ _ _ fact134 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact136 : ¬(Finite (sp44)) :=
  have _h298 : Nonempty (sp70) := condition32
  have _h299 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic27 _ _ _ Shared03.fact1152 («conditional_rule.product-finite» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(Finite (sp20)) :=
  propLogic28 _ _ _ fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact138 : ¬(Countable (sp44)) :=
  have _h304 : Nonempty (sp70) := condition32
  have _h305 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic31 _ _ _ Shared00.fact353 («conditional_rule.product-countable» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(Countable (sp20)) :=
  propLogic28 _ _ _ fact138 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact140 : ¬(FirstCountableTopology (sp44)) :=
  have _h310 : Nonempty (sp70) := condition32
  propLogic15 _ _ Shared03.fact179 («conditional_rule.product-first-countable-second-factor» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : ¬(FirstCountableTopology (sp20)) :=
  propLogic28 _ _ _ fact140 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact142 : ¬(SecondCountableTopology (sp44)) :=
  have _h315 : Nonempty (sp70) := condition32
  propLogic15 _ _ Shared03.fact200 («conditional_rule.product-second-countable-second-factor» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact143 : ¬(SecondCountableTopology (sp20)) :=
  propLogic28 _ _ _ fact142 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact144 : ¬(BaireSpace (sp44)) :=
  have _h320 : Nonempty (sp70) := condition32
  have _h321 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic70 _ _ _ _ _ _ _ Shared03.fact603 («conditional_rule.product-baire-transfers» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : ¬(BaireSpace (sp20)) :=
  propLogic28 _ _ _ fact144 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact146 : TopologyByExample.TDSpace (sp44) :=
  propLogic40 _ _ _ Shared00.fact342 Shared03.fact616 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : T1Space (sp44) :=
  propLogic40 _ _ _ Shared02.fact1231 Shared03.fact215 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact149 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact150 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact151 : TopologyByExample.TDSpace (sp64) :=
  propLogic55 _ _ _ Shared00.fact41 fact150 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact152 : T1Space (sp64) :=
  propLogic55 _ _ _ Shared00.fact37 fact149 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact153 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact154 : TopologyByExample.KCSpace (sp64) :=
  propLogic55 _ _ _ Shared00.fact27 fact153 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact155 : T2Space (sp64) :=
  propLogic55 _ _ _ Shared00.fact26 fact148 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact156 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact157 : TopologyByExample.DSpace (sp64) :=
  propLogic55 _ _ _ Shared00.fact38 fact156 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact158 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact153 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact159 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic55 _ _ _ Shared00.fact43 fact158 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact160 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact161 : TopologyByExample.SoberSpace (sp64) :=
  propLogic55 _ _ _ Shared00.fact35 fact160 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact162 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic26 _ _ _ Shared00.fact16 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact163 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic26 _ _ _ Shared00.fact42 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact164 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic26 _ _ _ Shared00.fact20 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact165 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic26 _ _ _ Shared00.fact19 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact166 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic26 _ _ _ Shared00.fact36 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact167 : ¬(CompactSpace (sp64)) :=
  propLogic26 _ _ _ Shared00.fact32 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact168 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic26 _ _ _ Shared00.fact33 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact169 : ¬(PrespectralSpace (sp64)) :=
  propLogic26 _ _ _ Shared00.fact34 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact170 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact171 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic55 _ _ _ Shared00.fact28 fact170 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact172 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic26 _ _ _ Shared00.fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact173 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact174 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact175 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact176 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact177 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic35 _ _ _ fact176 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact178 : ¬(Finite (sp64)) :=
  propLogic26 _ _ _ Shared00.fact39 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact179 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact180 : Countable (sp64) :=
  propLogic55 _ _ _ Shared00.fact17 fact179 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact181 : ¬(FirstCountableTopology (sp64)) :=
  propLogic26 _ _ _ Shared00.fact15 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact182 : ¬(SecondCountableTopology (sp64)) :=
  propLogic26 _ _ _ Shared00.fact18 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact183 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact184 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic66 _ _ _ _ fact179 fact149 fact183 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition185 : Nonempty TopologyByExample.KirchSpace := by
  have h396 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h396
private theorem fact186 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h397 : Nonempty TopologyByExample.KirchSpace := condition185
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact187 : ¬(BaireSpace (sp64)) :=
  propLogic35 _ _ _ fact186 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact188 : T0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact189 : T0Space (sp64) :=
  propLogic55 _ _ _ Shared00.fact24 fact188 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact190 : TopologyByExample.TDSpace (sp35) :=
  propLogic33 _ _ _ Shared02.fact361 Shared01.fact695 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact191 : ¬(T1Space (sp35)) :=
  propLogic28 _ _ _ Shared01.fact698 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact192 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic28 _ _ _ Shared01.fact685 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact193 : ¬(T2Space (sp35)) :=
  propLogic28 _ _ _ Shared01.fact699 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact194 : TopologyByExample.DSpace (sp35) :=
  propLogic33 _ _ _ Shared02.fact370 Shared01.fact681 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact195 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic28 _ _ _ Shared01.fact700 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact196 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic28 _ _ _ Shared01.fact692 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact197 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic24 _ _ _ Shared02.fact348 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact198 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic24 _ _ _ Shared02.fact374 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact199 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic24 _ _ _ Shared02.fact355 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact200 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic24 _ _ _ Shared02.fact362 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact201 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic33 _ _ _ Shared02.fact366 Shared01.fact677 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact202 : ¬(CompactSpace (sp35)) :=
  propLogic24 _ _ _ Shared02.fact364 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact203 : LocallyCompactSpace (sp35) :=
  propLogic33 _ _ _ Shared02.fact365 Shared01.fact686 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact204 : ¬(PrespectralSpace (sp35)) :=
  propLogic24 _ _ _ Shared02.fact354 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact205 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic28 _ _ _ Shared01.fact671 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact206 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic24 _ _ _ Shared02.fact373 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact207 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic24 _ _ _ Shared02.fact353 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact208 : ¬(Finite (sp35)) :=
  propLogic24 _ _ _ Shared02.fact371 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact209 : ¬(Countable (sp35)) :=
  propLogic24 _ _ _ Shared02.fact369 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact210 : FirstCountableTopology (sp35) :=
  propLogic33 _ _ _ Shared02.fact372 Shared01.fact684 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact211 : ¬(SecondCountableTopology (sp35)) :=
  propLogic24 _ _ _ Shared02.fact375 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact212 : ¬(BaireSpace (sp35)) :=
  propLogic28 _ _ _ Shared01.fact668 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact213 : T0Space (sp35) :=
  propLogic33 _ _ _ Shared02.fact377 Shared01.fact696 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact214 : TopologyByExample.TDSpace (sp40) :=
  propLogic33 _ _ _ Shared02.fact361 Shared02.fact715 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact215 : T1Space (sp40) :=
  propLogic33 _ _ _ Shared02.fact344 Shared02.fact718 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact216 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic28 _ _ _ Shared02.fact703 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact217 : ¬(T2Space (sp40)) :=
  propLogic28 _ _ _ Shared02.fact720 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact218 : TopologyByExample.DSpace (sp40) :=
  propLogic33 _ _ _ Shared02.fact370 Shared02.fact696 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact219 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic28 _ _ _ Shared02.fact721 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact220 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic28 _ _ _ Shared02.fact712 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact221 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic24 _ _ _ Shared02.fact348 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact222 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic24 _ _ _ Shared02.fact374 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact223 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic24 _ _ _ Shared02.fact355 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact224 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic24 _ _ _ Shared02.fact362 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact225 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic33 _ _ _ Shared02.fact366 Shared02.fact691 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact226 : ¬(CompactSpace (sp40)) :=
  propLogic24 _ _ _ Shared02.fact364 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact227 : LocallyCompactSpace (sp40) :=
  propLogic33 _ _ _ Shared02.fact365 Shared02.fact704 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact228 : ¬(PrespectralSpace (sp40)) :=
  propLogic24 _ _ _ Shared02.fact354 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact229 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic28 _ _ _ Shared02.fact682 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact230 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic24 _ _ _ Shared02.fact373 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact231 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic24 _ _ _ Shared02.fact353 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact232 : ¬(Finite (sp40)) :=
  propLogic24 _ _ _ Shared02.fact371 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact233 : ¬(Countable (sp40)) :=
  propLogic24 _ _ _ Shared02.fact369 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact234 : FirstCountableTopology (sp40) :=
  propLogic33 _ _ _ Shared02.fact372 Shared02.fact701 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact235 : ¬(SecondCountableTopology (sp40)) :=
  propLogic24 _ _ _ Shared02.fact375 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact236 : ¬(BaireSpace (sp40)) :=
  propLogic28 _ _ _ Shared02.fact680 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact237 : T0Space (sp40) :=
  propLogic33 _ _ _ Shared02.fact377 Shared02.fact717 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact238 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic35 _ _ _ Shared02.fact512 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact239 : ¬(T1Space (sp63)) :=
  propLogic35 _ _ _ Shared02.fact887 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact240 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic35 _ _ _ Shared01.fact960 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact241 : ¬(T2Space (sp63)) :=
  propLogic35 _ _ _ Shared01.fact964 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact242 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic35 _ _ _ Shared03.fact564 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact243 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic35 _ _ _ Shared03.fact591 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact244 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic35 _ _ _ Shared03.fact592 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact245 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic26 _ _ _ Shared02.fact348 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact246 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic26 _ _ _ Shared02.fact374 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact247 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic26 _ _ _ Shared02.fact355 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact248 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic26 _ _ _ Shared02.fact362 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact249 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic55 _ _ _ Shared02.fact366 Shared02.fact475 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact250 : ¬(CompactSpace (sp63)) :=
  propLogic26 _ _ _ Shared02.fact364 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact251 : LocallyCompactSpace (sp63) :=
  propLogic55 _ _ _ Shared02.fact365 Shared02.fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact252 : ¬(PrespectralSpace (sp63)) :=
  propLogic26 _ _ _ Shared02.fact354 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact253 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic55 _ _ _ Shared02.fact363 Shared03.fact993 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact254 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic26 _ _ _ Shared02.fact373 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact255 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic26 _ _ _ Shared02.fact353 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact256 : ¬(Finite (sp63)) :=
  propLogic26 _ _ _ Shared02.fact371 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact257 : ¬(Countable (sp63)) :=
  propLogic26 _ _ _ Shared02.fact369 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact258 : FirstCountableTopology (sp63) :=
  propLogic55 _ _ _ Shared02.fact372 Shared03.fact568 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact259 : ¬(SecondCountableTopology (sp63)) :=
  propLogic26 _ _ _ Shared02.fact375 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact260 : ¬(BaireSpace (sp63)) :=
  propLogic35 _ _ _ Shared02.fact884 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact261 : T0Space (sp63) :=
  propLogic55 _ _ _ Shared02.fact377 Shared03.fact590 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact262 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact752 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact263 : ¬(T1Space (sp43)) :=
  propLogic28 _ _ _ Shared03.fact755 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact264 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact747 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact265 : ¬(T2Space (sp43)) :=
  propLogic28 _ _ _ Shared03.fact757 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact266 : TopologyByExample.DSpace (sp43) :=
  propLogic33 _ _ _ Shared02.fact370 Shared03.fact741 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact267 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact758 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact268 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact751 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact269 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic24 _ _ _ Shared02.fact348 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact270 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic24 _ _ _ Shared02.fact374 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact271 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic24 _ _ _ Shared02.fact355 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact272 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic24 _ _ _ Shared02.fact362 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact273 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic33 _ _ _ Shared02.fact366 Shared03.fact738 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact274 : ¬(CompactSpace (sp43)) :=
  propLogic24 _ _ _ Shared02.fact364 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact275 : LocallyCompactSpace (sp43) :=
  propLogic33 _ _ _ Shared02.fact365 Shared03.fact748 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact276 : ¬(PrespectralSpace (sp43)) :=
  propLogic24 _ _ _ Shared02.fact354 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact277 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic33 _ _ _ Shared02.fact363 Shared03.fact734 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact278 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic24 _ _ _ Shared02.fact373 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact279 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic24 _ _ _ Shared02.fact353 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact280 : ¬(Finite (sp43)) :=
  propLogic24 _ _ _ Shared02.fact371 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact281 : ¬(Countable (sp43)) :=
  propLogic24 _ _ _ Shared02.fact369 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact282 : FirstCountableTopology (sp43) :=
  propLogic33 _ _ _ Shared02.fact372 Shared03.fact745 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact283 : ¬(SecondCountableTopology (sp43)) :=
  propLogic24 _ _ _ Shared02.fact375 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact284 : ¬(BaireSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact731 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact285 : T0Space (sp43) :=
  propLogic33 _ _ _ Shared02.fact377 Shared03.fact753 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact286 : TopologyByExample.TDSpace (sp48) :=
  propLogic55 _ _ _ Shared02.fact361 Shared03.fact438 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact287 : ¬(T1Space (sp48)) :=
  propLogic35 _ _ _ Shared03.fact441 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact288 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic35 _ _ _ Shared03.fact431 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact289 : ¬(T2Space (sp48)) :=
  propLogic35 _ _ _ Shared03.fact442 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact290 : TopologyByExample.DSpace (sp48) :=
  propLogic55 _ _ _ Shared02.fact370 Shared03.fact423 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact291 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic35 _ _ _ Shared03.fact443 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact292 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic35 _ _ _ Shared03.fact437 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact293 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic26 _ _ _ Shared02.fact348 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact294 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic26 _ _ _ Shared02.fact374 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact295 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic26 _ _ _ Shared02.fact355 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact296 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic26 _ _ _ Shared02.fact362 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact297 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic55 _ _ _ Shared02.fact366 Shared03.fact421 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact298 : ¬(CompactSpace (sp48)) :=
  propLogic26 _ _ _ Shared02.fact364 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact299 : LocallyCompactSpace (sp48) :=
  propLogic55 _ _ _ Shared02.fact365 Shared03.fact432 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact300 : ¬(PrespectralSpace (sp48)) :=
  propLogic26 _ _ _ Shared02.fact354 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact301 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic55 _ _ _ Shared02.fact363 Shared03.fact416 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact302 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic26 _ _ _ Shared02.fact373 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact303 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic26 _ _ _ Shared02.fact353 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact304 : ¬(Finite (sp48)) :=
  propLogic26 _ _ _ Shared02.fact371 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact305 : ¬(Countable (sp48)) :=
  propLogic26 _ _ _ Shared02.fact369 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact306 : FirstCountableTopology (sp48) :=
  propLogic55 _ _ _ Shared02.fact372 Shared03.fact430 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact307 : ¬(SecondCountableTopology (sp48)) :=
  propLogic26 _ _ _ Shared02.fact375 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact308 : ¬(BaireSpace (sp48)) :=
  propLogic35 _ _ _ Shared03.fact412 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact309 : T0Space (sp48) :=
  propLogic55 _ _ _ Shared02.fact377 Shared03.fact440 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact310 : TopologyByExample.TDSpace (sp68) :=
  propLogic32 _ _ _ Shared02.fact361 Shared03.fact433 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact311 : T1Space (sp68) :=
  propLogic32 _ _ _ Shared02.fact344 Shared03.fact400 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact312 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic27 _ _ _ Shared03.fact746 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact313 : ¬(T2Space (sp68)) :=
  propLogic27 _ _ _ Shared03.fact756 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact314 : TopologyByExample.DSpace (sp68) :=
  propLogic32 _ _ _ Shared02.fact370 Shared03.fact401 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact315 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic27 _ _ _ Shared03.fact402 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact316 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic27 _ _ _ Shared03.fact403 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact317 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic27 _ _ _ Shared03.fact398 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact318 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic27 _ _ _ Shared03.fact434 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact319 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic27 _ _ _ Shared03.fact405 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact320 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic27 _ _ _ Shared03.fact404 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact321 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic32 _ _ _ Shared02.fact366 Shared03.fact420 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact322 : ¬(CompactSpace (sp68)) :=
  propLogic31 _ _ _ Shared02.fact364 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact323 : LocallyCompactSpace (sp68) :=
  propLogic32 _ _ _ Shared02.fact365 Shared03.fact419 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact324 : ¬(PrespectralSpace (sp68)) :=
  propLogic31 _ _ _ Shared02.fact354 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact325 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic32 _ _ _ Shared02.fact363 Shared03.fact415 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact326 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic31 _ _ _ Shared02.fact373 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact327 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic27 _ _ _ Shared03.fact760 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact328 : ¬(Finite (sp68)) :=
  propLogic27 _ _ _ Shared03.fact426 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact329 : ¬(Countable (sp68)) :=
  propLogic31 _ _ _ Shared02.fact369 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact330 : FirstCountableTopology (sp68) :=
  propLogic32 _ _ _ Shared02.fact372 Shared03.fact429 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact331 : ¬(SecondCountableTopology (sp68)) :=
  propLogic31 _ _ _ Shared02.fact375 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact332 : ¬(BaireSpace (sp68)) :=
  propLogic27 _ _ _ Shared03.fact411 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact333 : T0Space (sp68) :=
  propLogic32 _ _ _ Shared02.fact377 Shared03.fact439 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact334 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic29 _ _ fact238 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition335 : Nonempty TopologyByExample.LongRay := by
  have h696 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h696
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition336 : Nonempty (sp63) := by
  have h697 : Nonempty TopologyByExample.LongRay := condition335
  let : Nonempty TopologyByExample.LongRay := h697
  have h695 : Nonempty (sp63) := inferInstance
  exact h695
private theorem fact337 : ¬(T1Space (sp38)) :=
  have _h698 : Nonempty (sp63) := condition336
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact338 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h701 : Nonempty (sp63) := condition336
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact339 : ¬(T2Space (sp38)) :=
  have _h704 : Nonempty (sp63) := condition336
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact340 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic29 _ _ fact242 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact341 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic29 _ _ fact243 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact342 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic29 _ _ fact244 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact343 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic29 _ _ fact245 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact344 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic29 _ _ fact246 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact345 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic29 _ _ fact247 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact346 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic29 _ _ fact248 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact347 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic34 _ _ fact249 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact348 : CompactSpace (sp38) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact349 : LocallyCompactSpace (sp38) :=
  propLogic34 _ _ fact251 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact350 : ¬(PrespectralSpace (sp38)) :=
  propLogic29 _ _ fact252 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact351 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic34 _ _ fact253 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact352 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic29 _ _ fact254 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact353 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h733 : Nonempty (sp63) := condition336
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact354 : ¬(Finite (sp38)) :=
  propLogic29 _ _ fact256 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact355 : ¬(Countable (sp38)) :=
  propLogic29 _ _ fact257 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact356 : FirstCountableTopology (sp38) :=
  propLogic34 _ _ fact258 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact357 : ¬(SecondCountableTopology (sp38)) :=
  propLogic29 _ _ fact259 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact358 : ¬(BaireSpace (sp38)) :=
  propLogic29 _ _ fact260 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact359 : T0Space (sp38) :=
  propLogic34 _ _ fact261 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact360 : TopologyByExample.TDSpace (sp49) :=
  propLogic34 _ _ fact310 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition361 : Nonempty (sp68) := by
  have h751 : Nonempty TopologyByExample.LongRay := condition335
  let : Nonempty TopologyByExample.LongRay := h751
  have h750 : Nonempty (sp68) := inferInstance
  exact h750
private theorem fact362 : ¬(T1Space (sp49)) :=
  have _h752 : Nonempty (sp68) := condition361
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact363 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h755 : Nonempty (sp68) := condition361
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact364 : ¬(T2Space (sp49)) :=
  have _h758 : Nonempty (sp68) := condition361
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact365 : TopologyByExample.DSpace (sp49) :=
  propLogic34 _ _ fact314 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact366 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic29 _ _ fact315 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact367 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic29 _ _ fact316 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact368 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic29 _ _ fact317 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact369 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic29 _ _ fact318 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact370 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic29 _ _ fact319 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact371 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic29 _ _ fact320 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact372 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic34 _ _ fact321 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact373 : CompactSpace (sp49) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact374 : LocallyCompactSpace (sp49) :=
  propLogic34 _ _ fact323 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact375 : ¬(PrespectralSpace (sp49)) :=
  propLogic29 _ _ fact324 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact376 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic34 _ _ fact325 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact377 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic29 _ _ fact326 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact378 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h787 : Nonempty (sp68) := condition361
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact379 : ¬(Finite (sp49)) :=
  propLogic29 _ _ fact328 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact380 : ¬(Countable (sp49)) :=
  propLogic29 _ _ fact329 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact381 : FirstCountableTopology (sp49) :=
  propLogic34 _ _ fact330 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact382 : ¬(SecondCountableTopology (sp49)) :=
  propLogic29 _ _ fact331 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact383 : ¬(BaireSpace (sp49)) :=
  propLogic29 _ _ fact332 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact384 : T0Space (sp49) :=
  propLogic34 _ _ fact333 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact385 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h802 : Nonempty (sp70) := condition32
  have _h803 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic26 _ _ _ Shared00.fact338 («conditional_rule.product-alexandrov» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact386 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h806 : Nonempty (sp70) := condition32
  have _h807 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic36 _ _ _ _ _ Shared00.fact358 («conditional_rule.product-scott-transfers» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact387 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h810 : Nonempty (sp70) := condition32
  have _h811 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic26 _ _ _ Shared00.fact337 («conditional_rule.product-b-space» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact388 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h814 : Nonempty (sp70) := condition32
  have _h815 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic26 _ _ _ Shared00.fact343 («conditional_rule.product-c-space» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact389 : ¬(PrespectralSpace (sp52)) :=
  have _h818 : Nonempty (sp70) := condition32
  have _h819 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic26 _ _ _ Shared00.fact336 («conditional_rule.product-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact390 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h822 : Nonempty (sp70) := condition32
  have _h823 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic26 _ _ _ Shared00.fact355 («conditional_rule.product-noetherian» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact391 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h826 : Nonempty (sp70) := condition32
  have _h827 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic26 _ _ _ Shared00.fact362 («conditional_rule.product-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact392 : ¬(Finite (sp52)) :=
  have _h830 : Nonempty (sp70) := condition32
  have _h831 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic26 _ _ _ Shared00.fact356 («conditional_rule.product-finite» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact393 : ¬(Countable (sp52)) :=
  have _h834 : Nonempty (sp70) := condition32
  have _h835 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic26 _ _ _ Shared00.fact353 («conditional_rule.product-countable» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact394 : FirstCountableTopology (sp70) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact395 : FirstCountableTopology (sp52) :=
  propLogic18 _ _ _ fact394 Shared03.fact701 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact396 : SecondCountableTopology (sp70) :=
  have h842 : Finite Bool := inferInstance
  let : Finite Bool := h842
  have h843 : Countable Bool := (by
    let I := Bool
    let h_finite := h842
    exact (inferInstance))
  let : Countable Bool := h843
  (by
    let I := Bool
    let h_finite := h842
    let h_countable := h843
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact397 : SecondCountableTopology (sp52) :=
  propLogic18 _ _ _ fact396 Shared03.fact776 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact398 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic28 _ _ _ Shared03.fact752 («conditional_rule.sum-t-d» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact399 : ¬(T1Space (sp31)) :=
  propLogic28 _ _ _ Shared03.fact755 («conditional_rule.sum-t1» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact400 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic24 _ _ _ Shared00.fact357 («conditional_rule.sum-kc-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact401 : ¬(T2Space (sp31)) :=
  propLogic24 _ _ _ Shared00.fact361 («conditional_rule.sum-t2» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact402 : TopologyByExample.DSpace (sp31) :=
  propLogic33 _ _ _ Shared02.fact1232 Shared03.fact741 («conditional_rule.sum-d-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact403 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic28 _ _ _ Shared03.fact758 («conditional_rule.sum-well-filtered» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact404 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic28 _ _ _ Shared03.fact751 («conditional_rule.sum-sober» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact405 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic24 _ _ _ Shared00.fact338 («conditional_rule.sum-alexandrov» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact406 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic24 _ _ _ Shared00.fact358 («conditional_rule.sum-scott» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact407 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic24 _ _ _ Shared00.fact337 («conditional_rule.sum-b-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact408 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic24 _ _ _ Shared00.fact343 («conditional_rule.sum-c-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact409 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic33 _ _ _ Shared02.fact1224 Shared03.fact738 («conditional_rule.sum-core-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact410 : ¬(CompactSpace (sp31)) :=
  propLogic24 _ _ _ Shared00.fact347 («conditional_rule.sum-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact411 : LocallyCompactSpace (sp31) :=
  propLogic33 _ _ _ Shared02.fact1223 Shared03.fact748 («conditional_rule.sum-locally-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact412 : ¬(PrespectralSpace (sp31)) :=
  propLogic24 _ _ _ Shared00.fact336 («conditional_rule.sum-compact-open-basis» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact413 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic24 _ _ _ Shared00.fact344 («conditional_rule.sum-coherent» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact414 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic24 _ _ _ Shared00.fact355 («conditional_rule.sum-noetherian» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact415 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic24 _ _ _ Shared00.fact362 («conditional_rule.sum-zero-dimensional» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact416 : ¬(Finite (sp31)) :=
  propLogic24 _ _ _ Shared00.fact356 («conditional_rule.sum-finite» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact417 : ¬(Countable (sp31)) :=
  propLogic24 _ _ _ Shared00.fact353 («conditional_rule.sum-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact418 : FirstCountableTopology (sp31) :=
  propLogic33 _ _ _ fact394 Shared03.fact745 («conditional_rule.sum-first-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact419 : SecondCountableTopology (sp31) :=
  propLogic33 _ _ _ fact396 Shared03.fact750 («conditional_rule.sum-second-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact420 : ¬(BaireSpace (sp31)) :=
  propLogic28 _ _ _ Shared03.fact731 («conditional_rule.sum-baire» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact421 : T0Space (sp31) :=
  propLogic33 _ _ _ Shared02.fact1237 Shared03.fact753 («conditional_rule.sum-t0» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact422 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic24 _ _ _ Shared03.fact113 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact423 : ¬(T1Space (sp6)) :=
  propLogic24 _ _ _ Shared03.fact754 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact424 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic24 _ _ _ Shared03.fact1094 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact425 : ¬(T2Space (sp6)) :=
  propLogic24 _ _ _ Shared03.fact1105 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact426 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic28 _ _ _ Shared00.fact669 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact427 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic28 _ _ _ fact426 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact428 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic28 _ _ _ Shared00.fact687 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact429 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic28 _ _ _ fact428 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact430 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic28 _ _ _ Shared00.fact680 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact431 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic28 _ _ _ fact430 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact432 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic24 _ _ _ Shared03.fact114 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact433 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic28 _ _ _ Shared00.fact678 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact434 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic28 _ _ _ fact433 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact435 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic28 _ _ _ Shared00.fact660 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact436 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic28 _ _ _ fact435 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact437 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic28 _ _ _ Shared00.fact662 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact438 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic28 _ _ _ fact437 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact439 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic33 _ _ _ Shared03.fact152 Shared00.fact666 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact440 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic33 _ _ _ Shared03.fact149 fact439 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact441 : ¬(CompactSpace (sp26)) :=
  propLogic24 _ _ _ Shared03.fact142 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact442 : ¬(CompactSpace (sp6)) :=
  propLogic28 _ _ _ fact441 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact443 : LocallyCompactSpace (sp26) :=
  propLogic33 _ _ _ Shared03.fact151 Shared00.fact675 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact444 : LocallyCompactSpace (sp6) :=
  propLogic33 _ _ _ Shared03.fact148 fact443 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact445 : PrespectralSpace (sp26) :=
  propLogic33 _ _ _ Shared03.fact1028 Shared00.fact665 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact446 : PrespectralSpace (sp6) :=
  propLogic33 _ _ _ Shared03.fact637 fact445 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact447 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic28 _ _ _ Shared00.fact663 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact448 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic28 _ _ _ fact447 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact449 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic24 _ _ _ Shared03.fact191 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic28 _ _ _ fact449 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact451 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic24 _ _ _ Shared03.fact1109 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact452 : ¬(Finite (sp6)) :=
  propLogic24 _ _ _ Shared03.fact176 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact453 : ¬(Countable (sp26)) :=
  propLogic28 _ _ _ Shared00.fact668 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact454 : ¬(Countable (sp6)) :=
  propLogic28 _ _ _ fact453 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact455 : FirstCountableTopology (sp26) :=
  propLogic33 _ _ _ Shared03.fact1036 Shared00.fact672 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact456 : FirstCountableTopology (sp6) :=
  propLogic33 _ _ _ Shared03.fact744 fact455 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact457 : SecondCountableTopology (sp26) :=
  propLogic33 _ _ _ Shared03.fact1050 Shared00.fact679 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact458 : SecondCountableTopology (sp6) :=
  propLogic33 _ _ _ Shared03.fact743 fact457 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact459 : ¬(BaireSpace (sp26)) :=
  propLogic28 _ _ _ Shared00.fact661 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact460 : ¬(BaireSpace (sp6)) :=
  propLogic28 _ _ _ fact459 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact461 : T0Space (sp26) :=
  propLogic33 _ _ _ Shared03.fact214 Shared00.fact683 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact462 : T0Space (sp6) :=
  propLogic33 _ _ _ Shared03.fact112 fact461 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact463 : TopologyByExample.TDSpace (sp26) :=
  propLogic33 _ _ _ Shared02.fact337 Shared00.fact682 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact464 : ¬(T1Space (sp26)) :=
  propLogic24 _ _ _ Shared03.fact1057 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact465 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic24 _ _ _ Shared03.fact1042 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact466 : ¬(T2Space (sp26)) :=
  propLogic24 _ _ _ Shared03.fact1062 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact467 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic28 _ _ _ Shared00.fact659 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact468 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic24 _ _ _ Shared03.fact1041 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact469 : ¬(Finite (sp26)) :=
  propLogic24 _ _ _ Shared03.fact1034 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact470 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic26 _ _ _ Shared03.fact752 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact471 : ¬(T1Space (sp10)) :=
  propLogic26 _ _ _ Shared03.fact755 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact472 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic26 _ _ _ Shared03.fact747 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact473 : ¬(T2Space (sp10)) :=
  propLogic26 _ _ _ Shared03.fact757 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact474 : TopologyByExample.DSpace (sp51) :=
  propLogic40 _ _ _ Shared03.fact1047 Shared03.fact60 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact475 : TopologyByExample.DSpace (sp10) :=
  propLogic55 _ _ _ Shared03.fact741 fact474 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact476 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic26 _ _ _ Shared03.fact758 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact477 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic26 _ _ _ Shared03.fact751 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact478 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic26 _ _ _ Shared03.fact729 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact479 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic26 _ _ _ Shared03.fact749 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact480 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic26 _ _ _ Shared03.fact730 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact481 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic26 _ _ _ Shared03.fact732 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact482 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic40 _ _ _ Shared03.fact152 Shared03.fact58 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact483 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic55 _ _ _ Shared03.fact738 fact482 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition484 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1019 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1019
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition485 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1021 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1021
private theorem fact486 : ¬(CompactSpace (sp51)) :=
  have _h1020 : Nonempty TopologyByExample.KhalimskyLine := condition484
  have _h1022 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition485
  propLogic31 _ _ _ Shared03.fact142 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact487 : ¬(CompactSpace (sp10)) :=
  propLogic35 _ _ _ fact486 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact488 : LocallyCompactSpace (sp51) :=
  propLogic40 _ _ _ Shared03.fact151 Shared03.fact52 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact489 : LocallyCompactSpace (sp10) :=
  propLogic55 _ _ _ Shared03.fact748 fact488 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact490 : PrespectralSpace (sp51) :=
  propLogic40 _ _ _ Shared03.fact1028 Shared03.fact51 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact491 : PrespectralSpace (sp10) :=
  propLogic55 _ _ _ Shared03.fact737 fact490 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact492 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h1035 : Nonempty TopologyByExample.KhalimskyLine := condition484
  have _h1036 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition485
  propLogic69 _ _ _ _ _ Shared03.fact56 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact493 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic35 _ _ _ fact492 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact494 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1041 : Nonempty TopologyByExample.KhalimskyLine := condition484
  have _h1042 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition485
  propLogic27 _ _ _ Shared03.fact65 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact495 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic35 _ _ _ fact494 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact496 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic26 _ _ _ Shared03.fact761 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact497 : ¬(Finite (sp10)) :=
  propLogic26 _ _ _ Shared03.fact742 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact498 : ¬(Countable (sp51)) :=
  have _h1051 : Nonempty TopologyByExample.KhalimskyLine := condition484
  have _h1052 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition485
  propLogic27 _ _ _ Shared03.fact59 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact499 : ¬(Countable (sp10)) :=
  propLogic35 _ _ _ fact498 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact500 : FirstCountableTopology (sp51) :=
  propLogic40 _ _ _ Shared03.fact1036 Shared03.fact63 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact501 : FirstCountableTopology (sp10) :=
  propLogic55 _ _ _ Shared03.fact745 fact500 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact502 : SecondCountableTopology (sp51) :=
  propLogic40 _ _ _ Shared03.fact1050 Shared03.fact62 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact503 : SecondCountableTopology (sp10) :=
  propLogic55 _ _ _ Shared03.fact750 fact502 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact504 : ¬(BaireSpace (sp10)) :=
  propLogic26 _ _ _ Shared03.fact731 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact505 : T0Space (sp51) :=
  propLogic40 _ _ _ Shared03.fact214 Shared03.fact68 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact506 : T0Space (sp10) :=
  propLogic55 _ _ _ Shared03.fact753 fact505 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact507 : TopologyByExample.TDSpace (sp34) :=
  propLogic33 _ _ _ Shared02.fact337 Shared02.fact715 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact508 : ¬(T1Space (sp34)) :=
  propLogic24 _ _ _ Shared03.fact1057 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact509 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic24 _ _ _ Shared03.fact1042 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact510 : ¬(T2Space (sp34)) :=
  propLogic24 _ _ _ Shared03.fact1062 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact511 : TopologyByExample.DSpace (sp34) :=
  propLogic33 _ _ _ Shared03.fact1047 Shared02.fact696 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact512 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact721 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact513 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact712 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact514 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic28 _ _ _ Shared02.fact671 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact515 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact708 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact516 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact674 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact517 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact681 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact518 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic33 _ _ _ Shared03.fact152 Shared02.fact691 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact519 : ¬(CompactSpace (sp34)) :=
  propLogic24 _ _ _ Shared03.fact142 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact520 : LocallyCompactSpace (sp34) :=
  propLogic33 _ _ _ Shared03.fact151 Shared02.fact704 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact521 : PrespectralSpace (sp34) :=
  propLogic33 _ _ _ Shared03.fact1028 Shared02.fact688 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact522 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact682 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact523 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic24 _ _ _ Shared03.fact191 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact524 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic24 _ _ _ Shared03.fact1041 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact525 : ¬(Finite (sp34)) :=
  propLogic24 _ _ _ Shared03.fact1034 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact526 : ¬(Countable (sp34)) :=
  propLogic28 _ _ _ Shared02.fact693 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact527 : FirstCountableTopology (sp34) :=
  propLogic33 _ _ _ Shared03.fact1036 Shared02.fact701 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact528 : SecondCountableTopology (sp34) :=
  propLogic33 _ _ _ Shared03.fact1050 Shared02.fact709 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact529 : ¬(BaireSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact680 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact530 : T0Space (sp34) :=
  propLogic33 _ _ _ Shared03.fact214 Shared02.fact717 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact531 : TopologyByExample.TDSpace (sp61) :=
  propLogic55 _ _ _ Shared01.fact380 Shared03.fact714 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact532 : ¬(T1Space (sp61)) :=
  propLogic35 _ _ _ Shared03.fact889 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact533 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact875 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact534 : ¬(T2Space (sp61)) :=
  propLogic35 _ _ _ Shared03.fact891 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact535 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact171 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact536 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact883 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact537 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact884 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact538 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic26 _ _ _ Shared01.fact353 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact539 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic26 _ _ _ Shared01.fact381 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact540 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic26 _ _ _ Shared01.fact359 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact541 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic26 _ _ _ Shared01.fact358 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact542 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic26 _ _ _ Shared01.fact370 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact543 : ¬(CompactSpace (sp61)) :=
  propLogic26 _ _ _ Shared01.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact544 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic26 _ _ _ Shared01.fact357 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact545 : ¬(PrespectralSpace (sp61)) :=
  propLogic26 _ _ _ Shared01.fact366 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact546 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic55 _ _ _ Shared01.fact362 Shared03.fact1086 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact547 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic26 _ _ _ Shared01.fact379 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact548 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic26 _ _ _ Shared01.fact384 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact549 : ¬(Finite (sp61)) :=
  propLogic26 _ _ _ Shared01.fact376 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact550 : ¬(Countable (sp61)) :=
  propLogic26 _ _ _ Shared01.fact373 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact551 : FirstCountableTopology (sp61) :=
  propLogic55 _ _ _ Shared01.fact378 Shared03.fact701 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact552 : SecondCountableTopology (sp61) :=
  propLogic55 _ _ _ Shared01.fact377 Shared03.fact776 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact553 : ¬(BaireSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact674 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact554 : T0Space (sp61) :=
  propLogic55 _ _ _ Shared01.fact382 Shared03.fact217 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact555 : TopologyByExample.TDSpace (sp37) :=
  propLogic34 _ _ fact531 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition556 : Nonempty (sp61) := by
  have h1169 : Nonempty TopologyByExample.NatUpperSpace := condition33
  let : Nonempty TopologyByExample.NatUpperSpace := h1169
  have h1168 : Nonempty (sp61) := inferInstance
  exact h1168
private theorem fact557 : ¬(T1Space (sp37)) :=
  have _h1170 : Nonempty (sp61) := condition556
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact558 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h1173 : Nonempty (sp61) := condition556
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact559 : ¬(T2Space (sp37)) :=
  have _h1176 : Nonempty (sp61) := condition556
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact560 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic29 _ _ fact535 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact561 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic29 _ _ fact536 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact562 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic29 _ _ fact537 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact563 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic29 _ _ fact538 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact564 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic29 _ _ fact539 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact565 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic29 _ _ fact540 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact566 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic29 _ _ fact541 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact567 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic29 _ _ fact542 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact568 : CompactSpace (sp37) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact569 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic29 _ _ fact544 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact570 : ¬(PrespectralSpace (sp37)) :=
  propLogic29 _ _ fact545 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact571 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic34 _ _ fact546 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact572 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic29 _ _ fact547 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact573 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h1205 : Nonempty (sp61) := condition556
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact574 : ¬(Finite (sp37)) :=
  propLogic29 _ _ fact549 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact575 : ¬(Countable (sp37)) :=
  propLogic29 _ _ fact550 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact576 : FirstCountableTopology (sp37) :=
  propLogic34 _ _ fact551 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact577 : SecondCountableTopology (sp37) :=
  propLogic34 _ _ fact552 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact578 : ¬(BaireSpace (sp37)) :=
  propLogic29 _ _ fact553 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact579 : T0Space (sp37) :=
  propLogic34 _ _ fact554 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact580 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact581 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1222 : Nonempty TopologyByExample.KirchSpace := condition185
  propLogic2 _ _ fact183 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact582 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic77 _ _ _ fact580 fact581 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact583 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic38 _ _ _ fact149 fact582 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact584 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact150 fact583 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact585 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic47 _ _ _ fact148 fact174 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact586 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact585 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact587 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact586 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact588 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact587 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact589 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic10 _ _ _ fact160 fact586 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact590 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact591 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic120 _ _ _ _ fact590 fact148 fact174 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact592 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact591 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact593 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact586 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact594 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact592 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact595 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic121 _ _ _ fact183 fact581 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact596 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic38 _ _ _ fact188 fact595 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact597 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic13 _ _ _ fact179 fact590 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact598 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic24 _ _ _ Shared03.fact113 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact599 : ¬(T1Space (sp15)) :=
  propLogic24 _ _ _ Shared03.fact754 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact600 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic24 _ _ _ Shared03.fact1094 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact601 : ¬(T2Space (sp15)) :=
  propLogic24 _ _ _ Shared03.fact1105 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact602 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic28 _ _ _ Shared03.fact772 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact603 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic28 _ _ _ fact602 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact604 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic28 _ _ _ Shared03.fact781 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact605 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic28 _ _ _ fact604 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact606 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic28 _ _ _ Shared03.fact778 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact607 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic28 _ _ _ fact606 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact608 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic24 _ _ _ Shared03.fact114 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact609 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic28 _ _ _ Shared03.fact775 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact610 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic28 _ _ _ fact609 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact611 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic28 _ _ _ Shared03.fact763 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact612 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic28 _ _ _ fact611 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact613 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic28 _ _ _ Shared03.fact765 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact614 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic28 _ _ _ fact613 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact615 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic33 _ _ _ Shared03.fact152 Shared03.fact770 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact616 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic33 _ _ _ Shared03.fact149 fact615 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact617 : ¬(CompactSpace (sp41)) :=
  propLogic24 _ _ _ Shared03.fact142 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact618 : ¬(CompactSpace (sp15)) :=
  propLogic28 _ _ _ fact617 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact619 : LocallyCompactSpace (sp41) :=
  propLogic33 _ _ _ Shared03.fact151 Shared03.fact774 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact620 : LocallyCompactSpace (sp15) :=
  propLogic33 _ _ _ Shared03.fact148 fact619 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact621 : PrespectralSpace (sp41) :=
  propLogic33 _ _ _ Shared03.fact1028 Shared03.fact769 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact622 : PrespectralSpace (sp15) :=
  propLogic33 _ _ _ Shared03.fact637 fact621 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact623 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic33 _ _ _ Shared03.fact132 Shared03.fact767 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact624 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic33 _ _ _ Shared03.fact131 fact623 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact625 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic24 _ _ _ Shared03.fact191 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact626 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic28 _ _ _ fact625 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact627 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic24 _ _ _ Shared03.fact1109 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact628 : ¬(Finite (sp15)) :=
  propLogic24 _ _ _ Shared03.fact176 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact629 : Countable (sp41) :=
  propLogic33 _ _ _ Shared03.fact164 Shared03.fact771 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact630 : Countable (sp15) :=
  propLogic33 _ _ _ Shared03.fact163 fact629 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact631 : FirstCountableTopology (sp41) :=
  propLogic33 _ _ _ Shared03.fact1036 Shared03.fact773 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact632 : FirstCountableTopology (sp15) :=
  propLogic33 _ _ _ Shared03.fact744 fact631 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact633 : SecondCountableTopology (sp41) :=
  propLogic33 _ _ _ Shared03.fact1050 Shared03.fact777 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact634 : SecondCountableTopology (sp15) :=
  propLogic33 _ _ _ Shared03.fact743 fact633 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact635 : ¬(BaireSpace (sp41)) :=
  propLogic28 _ _ _ Shared03.fact764 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact636 : ¬(BaireSpace (sp15)) :=
  propLogic28 _ _ _ fact635 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact637 : T0Space (sp41) :=
  propLogic33 _ _ _ Shared03.fact214 Shared03.fact780 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact638 : T0Space (sp15) :=
  propLogic33 _ _ _ Shared03.fact112 fact637 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact639 : TopologyByExample.TDSpace (sp41) :=
  propLogic33 _ _ _ Shared02.fact337 Shared03.fact779 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact640 : ¬(T1Space (sp41)) :=
  propLogic24 _ _ _ Shared03.fact1057 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact641 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic24 _ _ _ Shared03.fact1042 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact642 : ¬(T2Space (sp41)) :=
  propLogic24 _ _ _ Shared03.fact1062 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact643 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic28 _ _ _ Shared03.fact762 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact644 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic24 _ _ _ Shared03.fact1041 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact645 : ¬(Finite (sp41)) :=
  propLogic24 _ _ _ Shared03.fact1034 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact646 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact752 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact647 : ¬(T1Space (sp39)) :=
  propLogic24 _ _ _ Shared03.fact1057 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact648 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic24 _ _ _ Shared03.fact1042 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact649 : ¬(T2Space (sp39)) :=
  propLogic24 _ _ _ Shared03.fact1062 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact650 : TopologyByExample.DSpace (sp39) :=
  propLogic33 _ _ _ Shared03.fact1047 Shared03.fact741 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact651 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact758 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact652 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact751 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact653 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic28 _ _ _ Shared03.fact729 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact654 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact749 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact655 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact730 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact656 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact732 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact657 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic33 _ _ _ Shared03.fact152 Shared03.fact738 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact658 : ¬(CompactSpace (sp39)) :=
  propLogic24 _ _ _ Shared03.fact142 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact659 : LocallyCompactSpace (sp39) :=
  propLogic33 _ _ _ Shared03.fact151 Shared03.fact748 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact660 : PrespectralSpace (sp39) :=
  propLogic33 _ _ _ Shared03.fact1028 Shared03.fact737 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact661 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic33 _ _ _ Shared03.fact132 Shared03.fact734 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact662 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic24 _ _ _ Shared03.fact191 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact663 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic24 _ _ _ Shared03.fact1041 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact664 : ¬(Finite (sp39)) :=
  propLogic24 _ _ _ Shared03.fact1034 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact665 : Countable (sp39) :=
  propLogic33 _ _ _ Shared03.fact164 Shared03.fact739 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact666 : FirstCountableTopology (sp39) :=
  propLogic33 _ _ _ Shared03.fact1036 Shared03.fact745 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact667 : SecondCountableTopology (sp39) :=
  propLogic33 _ _ _ Shared03.fact1050 Shared03.fact750 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact668 : ¬(BaireSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact731 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact669 : T0Space (sp39) :=
  propLogic33 _ _ _ Shared03.fact214 Shared03.fact753 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact670 : TopologyByExample.TDSpace (sp67) :=
  propLogic32 _ _ _ Shared02.fact337 Shared03.fact433 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact671 : ¬(T1Space (sp67)) :=
  propLogic31 _ _ _ Shared03.fact1057 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact672 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic27 _ _ _ Shared03.fact746 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact673 : ¬(T2Space (sp67)) :=
  propLogic27 _ _ _ Shared03.fact756 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact674 : TopologyByExample.DSpace (sp67) :=
  propLogic32 _ _ _ Shared03.fact1047 Shared03.fact401 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact675 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic27 _ _ _ Shared03.fact402 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact676 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic27 _ _ _ Shared03.fact403 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact677 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic27 _ _ _ Shared03.fact398 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact678 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic27 _ _ _ Shared03.fact434 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact679 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic27 _ _ _ Shared03.fact405 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact680 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic27 _ _ _ Shared03.fact404 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact681 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic32 _ _ _ Shared03.fact152 Shared03.fact420 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact682 : ¬(CompactSpace (sp67)) :=
  propLogic31 _ _ _ Shared03.fact142 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact683 : LocallyCompactSpace (sp67) :=
  propLogic32 _ _ _ Shared03.fact151 Shared03.fact419 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact684 : PrespectralSpace (sp67) :=
  propLogic32 _ _ _ Shared03.fact1028 Shared03.fact417 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact685 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic32 _ _ _ Shared03.fact132 Shared03.fact415 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact686 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic31 _ _ _ Shared03.fact191 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact687 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic27 _ _ _ Shared03.fact760 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact688 : ¬(Finite (sp67)) :=
  propLogic27 _ _ _ Shared03.fact426 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact689 : Countable (sp67) :=
  propLogic32 _ _ _ Shared03.fact164 Shared03.fact407 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact690 : FirstCountableTopology (sp67) :=
  propLogic32 _ _ _ Shared03.fact1036 Shared03.fact429 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact691 : SecondCountableTopology (sp67) :=
  propLogic32 _ _ _ Shared03.fact1050 Shared03.fact428 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact692 : ¬(BaireSpace (sp67)) :=
  propLogic27 _ _ _ Shared03.fact411 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact693 : T0Space (sp67) :=
  propLogic32 _ _ _ Shared03.fact214 Shared03.fact439 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact694 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic24 _ _ _ Shared03.fact113 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact695 : ¬(T1Space (sp28)) :=
  propLogic24 _ _ _ Shared03.fact754 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact696 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic24 _ _ _ Shared03.fact1094 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact697 : ¬(T2Space (sp28)) :=
  propLogic24 _ _ _ Shared03.fact1105 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact698 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic28 _ _ _ Shared01.fact1073 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact699 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic28 _ _ _ Shared01.fact1111 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact700 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic28 _ _ _ Shared01.fact1097 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact701 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic24 _ _ _ Shared03.fact114 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact702 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic33 _ _ _ Shared03.fact1097 Shared01.fact1092 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact703 : TopologyByExample.BSpace (sp59) :=
  propLogic55 _ _ _ Shared03.fact1027 Shared03.fact672 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact704 : TopologyByExample.BSpace (sp28) :=
  propLogic33 _ _ _ Shared03.fact146 fact703 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact705 : TopologyByExample.CSpace (sp59) :=
  propLogic55 _ _ _ Shared03.fact1046 Shared03.fact678 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact706 : TopologyByExample.CSpace (sp28) :=
  propLogic33 _ _ _ Shared03.fact147 fact705 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact707 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic33 _ _ _ Shared03.fact149 Shared01.fact1072 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact708 : ¬(CompactSpace (sp28)) :=
  propLogic28 _ _ _ Shared01.fact1064 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact709 : LocallyCompactSpace (sp28) :=
  propLogic33 _ _ _ Shared03.fact148 Shared01.fact1085 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact710 : PrespectralSpace (sp28) :=
  propLogic33 _ _ _ Shared03.fact637 Shared01.fact1069 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact711 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic55 _ _ _ Shared03.fact132 Shared03.fact1086 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact712 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic33 _ _ _ Shared03.fact131 fact711 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact713 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic28 _ _ _ Shared01.fact1087 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact714 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic24 _ _ _ Shared03.fact1109 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact715 : ¬(Finite (sp28)) :=
  propLogic24 _ _ _ Shared03.fact176 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact716 : Countable (sp59) :=
  propLogic55 _ _ _ Shared03.fact164 Shared03.fact166 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact717 : Countable (sp28) :=
  propLogic33 _ _ _ Shared03.fact163 fact716 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact718 : FirstCountableTopology (sp28) :=
  propLogic33 _ _ _ Shared03.fact744 Shared01.fact1078 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact719 : SecondCountableTopology (sp28) :=
  propLogic33 _ _ _ Shared03.fact743 Shared01.fact1096 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact720 : ¬(BaireSpace (sp28)) :=
  propLogic28 _ _ _ Shared01.fact1060 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact721 : T0Space (sp28) :=
  propLogic33 _ _ _ Shared03.fact112 Shared01.fact1100 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact722 : TopologyByExample.TDSpace (sp59) :=
  propLogic55 _ _ _ Shared02.fact337 Shared03.fact714 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact723 : AlexandrovDiscrete (sp59) :=
  propLogic55 _ _ _ Shared03.fact150 Shared03.fact156 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact724 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic29 _ _ fact646 («conditional_rule.open-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition725 : Nonempty (sp39) := by
  have h1508 : Nonempty TopologyByExample.KhalimskyLine := condition484
  let : Nonempty TopologyByExample.KhalimskyLine := h1508
  have h1507 : Nonempty (sp39) := inferInstance
  exact h1507
private theorem fact726 : ¬(T1Space (sp18)) :=
  have _h1509 : Nonempty (sp39) := condition725
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact727 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1512 : Nonempty (sp39) := condition725
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact728 : ¬(T2Space (sp18)) :=
  have _h1515 : Nonempty (sp39) := condition725
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact729 : TopologyByExample.DSpace (sp18) :=
  propLogic34 _ _ fact650 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact730 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic29 _ _ fact651 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact731 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic29 _ _ fact652 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact732 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic29 _ _ fact653 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact733 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic29 _ _ fact654 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact734 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic29 _ _ fact655 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact735 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic29 _ _ fact656 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact736 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic34 _ _ fact657 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact737 : CompactSpace (sp18) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact738 : LocallyCompactSpace (sp18) :=
  propLogic34 _ _ fact659 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact739 : PrespectralSpace (sp18) :=
  propLogic34 _ _ fact660 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact740 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic34 _ _ fact661 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact741 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic29 _ _ fact662 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact742 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1544 : Nonempty (sp39) := condition725
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact743 : ¬(Finite (sp18)) :=
  propLogic29 _ _ fact664 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact744 : Countable (sp18) :=
  propLogic34 _ _ fact665 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact745 : FirstCountableTopology (sp18) :=
  propLogic34 _ _ fact666 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact746 : SecondCountableTopology (sp18) :=
  propLogic34 _ _ fact667 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact747 : ¬(BaireSpace (sp18)) :=
  propLogic29 _ _ fact668 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact748 : T0Space (sp18) :=
  propLogic34 _ _ fact669 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact749 : TopologyByExample.TDSpace (sp45) :=
  propLogic34 _ _ fact670 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition750 : Nonempty (sp67) := by
  have h1562 : Nonempty TopologyByExample.KhalimskyLine := condition484
  let : Nonempty TopologyByExample.KhalimskyLine := h1562
  have h1561 : Nonempty (sp67) := inferInstance
  exact h1561
private theorem fact751 : ¬(T1Space (sp45)) :=
  have _h1563 : Nonempty (sp67) := condition750
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact752 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1566 : Nonempty (sp67) := condition750
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact753 : ¬(T2Space (sp45)) :=
  have _h1569 : Nonempty (sp67) := condition750
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact754 : TopologyByExample.DSpace (sp45) :=
  propLogic34 _ _ fact674 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact755 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic29 _ _ fact675 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact756 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic29 _ _ fact676 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact757 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic29 _ _ fact677 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact758 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic29 _ _ fact678 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact759 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic29 _ _ fact679 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact760 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic29 _ _ fact680 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact761 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic34 _ _ fact681 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact762 : CompactSpace (sp45) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact763 : LocallyCompactSpace (sp45) :=
  propLogic34 _ _ fact683 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact764 : PrespectralSpace (sp45) :=
  propLogic34 _ _ fact684 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact765 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic34 _ _ fact685 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact766 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic29 _ _ fact686 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact767 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1598 : Nonempty (sp67) := condition750
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact768 : ¬(Finite (sp45)) :=
  propLogic29 _ _ fact688 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact769 : Countable (sp45) :=
  propLogic34 _ _ fact689 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact770 : FirstCountableTopology (sp45) :=
  propLogic34 _ _ fact690 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact771 : SecondCountableTopology (sp45) :=
  propLogic34 _ _ fact691 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact772 : ¬(BaireSpace (sp45)) :=
  propLogic29 _ _ fact692 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact773 : T0Space (sp45) :=
  propLogic34 _ _ fact693 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact774 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic29 _ _ fact694 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition775 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1616 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1616
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition776 : Nonempty (sp28) := by
  have h1617 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  let : Nonempty TopologyByExample.NatTopScottSpace := h1617
  have h1615 : Nonempty (sp28) := inferInstance
  exact h1615
private theorem fact777 : ¬(T1Space (sp9)) :=
  have _h1618 : Nonempty (sp28) := condition776
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact778 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h1621 : Nonempty (sp28) := condition776
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact779 : ¬(T2Space (sp9)) :=
  have _h1624 : Nonempty (sp28) := condition776
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact780 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic29 _ _ fact698 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact781 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic29 _ _ fact699 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact782 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic29 _ _ fact700 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact783 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic29 _ _ fact701 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact784 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic34 _ _ fact702 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact785 : TopologyByExample.BSpace (sp9) :=
  propLogic34 _ _ fact704 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact786 : TopologyByExample.CSpace (sp9) :=
  propLogic34 _ _ fact706 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact787 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic34 _ _ fact707 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact788 : CompactSpace (sp9) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact789 : LocallyCompactSpace (sp9) :=
  propLogic34 _ _ fact709 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact790 : PrespectralSpace (sp9) :=
  propLogic34 _ _ fact710 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact791 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic34 _ _ fact712 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact792 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic29 _ _ fact713 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact793 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1653 : Nonempty (sp28) := condition776
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact794 : ¬(Finite (sp9)) :=
  propLogic29 _ _ fact715 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact795 : Countable (sp9) :=
  propLogic34 _ _ fact717 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact796 : FirstCountableTopology (sp9) :=
  propLogic34 _ _ fact718 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact797 : SecondCountableTopology (sp9) :=
  propLogic34 _ _ fact719 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact798 : ¬(BaireSpace (sp9)) :=
  propLogic29 _ _ fact720 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact799 : T0Space (sp9) :=
  propLogic34 _ _ fact721 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact800 : TopologyByExample.TDSpace (sp32) :=
  propLogic34 _ _ fact722 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition801 : Nonempty (sp59) := by
  have h1671 : Nonempty TopologyByExample.KhalimskyLine := condition484
  let : Nonempty TopologyByExample.KhalimskyLine := h1671
  have h1670 : Nonempty (sp59) := inferInstance
  exact h1670
private theorem fact802 : ¬(T1Space (sp32)) :=
  have _h1672 : Nonempty (sp59) := condition801
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact803 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h1675 : Nonempty (sp59) := condition801
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact804 : ¬(T2Space (sp32)) :=
  have _h1678 : Nonempty (sp59) := condition801
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact805 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic29 _ _ Shared01.fact1073 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact806 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic29 _ _ Shared01.fact1111 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact807 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic29 _ _ Shared01.fact1097 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact808 : AlexandrovDiscrete (sp32) :=
  propLogic34 _ _ fact723 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact809 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic34 _ _ Shared01.fact1092 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact810 : TopologyByExample.BSpace (sp32) :=
  propLogic34 _ _ fact703 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact811 : TopologyByExample.CSpace (sp32) :=
  propLogic34 _ _ fact705 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact812 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic34 _ _ Shared01.fact1072 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact813 : CompactSpace (sp32) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact814 : LocallyCompactSpace (sp32) :=
  propLogic34 _ _ Shared01.fact1085 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact815 : PrespectralSpace (sp32) :=
  propLogic34 _ _ Shared01.fact1069 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact816 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic34 _ _ fact711 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact817 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic29 _ _ Shared01.fact1087 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact818 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h1707 : Nonempty (sp59) := condition801
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact819 : ¬(Finite (sp32)) :=
  propLogic29 _ _ Shared01.fact1075 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact820 : Countable (sp32) :=
  propLogic34 _ _ fact716 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact821 : FirstCountableTopology (sp32) :=
  propLogic34 _ _ Shared01.fact1078 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact822 : SecondCountableTopology (sp32) :=
  propLogic34 _ _ Shared01.fact1096 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact823 : ¬(BaireSpace (sp32)) :=
  propLogic29 _ _ Shared01.fact1060 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact824 : T0Space (sp32) :=
  propLogic34 _ _ Shared01.fact1100 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact825 : TopologyByExample.TDSpace (sp5) :=
  propLogic34 _ _ fact31 («conditional_rule.closed-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition826 : Nonempty (sp69) := by
  have h1725 : Nonempty (sp69) := inferInstance
  exact h1725
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition827 : Nonempty (sp23) := by
  have h1726 : Nonempty (sp69) := condition826
  let : Nonempty (sp69) := h1726
  have h1724 : Nonempty (sp23) := inferInstance
  exact h1724
private theorem fact828 : ¬(T1Space (sp5)) :=
  have _h1727 : Nonempty (sp23) := condition827
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact829 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1730 : Nonempty (sp23) := condition827
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact830 : ¬(T2Space (sp5)) :=
  have _h1733 : Nonempty (sp23) := condition827
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact831 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic29 _ _ fact41 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact832 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic29 _ _ fact43 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact833 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic29 _ _ fact45 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact834 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic25 _ _ fact48 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact835 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic37 _ _ _ fact50 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact836 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic29 _ _ fact61 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact837 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic29 _ _ fact63 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact838 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic34 _ _ fact71 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact839 : ¬(CompactSpace (sp5)) :=
  propLogic29 _ _ fact73 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact840 : LocallyCompactSpace (sp5) :=
  propLogic34 _ _ fact75 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact841 : ¬(PrespectralSpace (sp5)) :=
  propLogic29 _ _ fact76 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact842 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic29 _ _ fact78 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact843 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic29 _ _ fact83 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact844 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1762 : Nonempty (sp23) := condition827
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact845 : ¬(Finite (sp5)) :=
  propLogic29 _ _ fact87 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact846 : ¬(Countable (sp5)) :=
  propLogic29 _ _ fact92 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact847 : ¬(FirstCountableTopology (sp5)) :=
  propLogic29 _ _ fact97 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact848 : ¬(SecondCountableTopology (sp5)) :=
  propLogic29 _ _ fact100 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact849 : BaireSpace (sp5) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact850 : T0Space (sp5) :=
  propLogic34 _ _ fact106 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact851 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic29 _ _ Shared02.fact1236 («conditional_rule.closed-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition852 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1780 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1780
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition853 : Nonempty (sp20) := by
  have h1781 : Nonempty TopologyByExample.SpecRealSpace := condition852
  let : Nonempty TopologyByExample.SpecRealSpace := h1781
  have h1779 : Nonempty (sp20) := inferInstance
  exact h1779
private theorem fact854 : ¬(T1Space (sp4)) :=
  have _h1782 : Nonempty (sp20) := condition853
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp20)))
private theorem fact855 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1785 : Nonempty (sp20) := condition853
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp20)))
private theorem fact856 : ¬(T2Space (sp4)) :=
  have _h1788 : Nonempty (sp20) := condition853
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp20)))
private theorem fact857 : TopologyByExample.DSpace (sp4) :=
  propLogic34 _ _ Shared02.fact1234 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact858 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic29 _ _ fact113 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact859 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic29 _ _ fact115 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact860 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic25 _ _ fact117 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact861 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic37 _ _ _ fact119 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact862 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic29 _ _ fact121 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact863 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic29 _ _ fact123 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact864 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic34 _ _ Shared02.fact1226 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact865 : ¬(CompactSpace (sp4)) :=
  propLogic29 _ _ fact125 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact866 : LocallyCompactSpace (sp4) :=
  propLogic34 _ _ fact127 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact867 : ¬(PrespectralSpace (sp4)) :=
  propLogic29 _ _ fact129 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact868 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic29 _ _ fact131 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact869 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic29 _ _ fact133 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact870 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1817 : Nonempty (sp20) := condition853
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact871 : ¬(Finite (sp4)) :=
  propLogic29 _ _ fact137 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact872 : ¬(Countable (sp4)) :=
  propLogic29 _ _ fact139 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact873 : ¬(FirstCountableTopology (sp4)) :=
  propLogic29 _ _ fact141 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact874 : ¬(SecondCountableTopology (sp4)) :=
  propLogic29 _ _ fact143 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact875 : BaireSpace (sp4) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact876 : T0Space (sp4) :=
  propLogic34 _ _ Shared02.fact1239 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact877 : ¬(TopologyByExample.TDSpace (sp53)) :=
  have _h1832 : Nonempty (sp70) := condition32
  have _h1833 : Nonempty TopologyByExample.SpecRealSpace := condition852
  propLogic35 _ _ _ Shared03.fact833 («conditional_rule.product-t-d» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact878 : ¬(T1Space (sp53)) :=
  have _h1836 : Nonempty (sp70) := condition32
  have _h1837 : Nonempty TopologyByExample.SpecRealSpace := condition852
  propLogic35 _ _ _ Shared03.fact837 («conditional_rule.product-t1» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact879 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h1840 : Nonempty (sp70) := condition32
  have _h1841 : Nonempty TopologyByExample.SpecRealSpace := condition852
  propLogic60 _ _ _ Shared00.fact357 («conditional_rule.product-kc-space-factors» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact880 : ¬(T2Space (sp53)) :=
  have _h1844 : Nonempty (sp70) := condition32
  have _h1845 : Nonempty TopologyByExample.SpecRealSpace := condition852
  propLogic26 _ _ _ Shared00.fact361 («conditional_rule.product-t2» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact881 : TopologyByExample.DSpace (sp53) :=
  propLogic18 _ _ _ Shared02.fact1232 Shared03.fact819 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact882 : TopologyByExample.SoberSpace (sp53) :=
  propLogic18 _ _ _ Shared00.fact359 Shared03.fact798 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact883 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic3 _ _ fact882 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp53)))
private theorem fact884 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h1854 : Nonempty (sp70) := condition32
  have _h1855 : Nonempty TopologyByExample.SpecRealSpace := condition852
  propLogic26 _ _ _ Shared00.fact338 («conditional_rule.product-alexandrov» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact885 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h1858 : Nonempty (sp70) := condition32
  have _h1859 : Nonempty TopologyByExample.SpecRealSpace := condition852
  propLogic36 _ _ _ _ _ Shared00.fact358 («conditional_rule.product-scott-transfers» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact886 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h1862 : Nonempty (sp70) := condition32
  have _h1863 : Nonempty TopologyByExample.SpecRealSpace := condition852
  propLogic26 _ _ _ Shared00.fact337 («conditional_rule.product-b-space» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact887 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h1866 : Nonempty (sp70) := condition32
  have _h1867 : Nonempty TopologyByExample.SpecRealSpace := condition852
  propLogic26 _ _ _ Shared00.fact343 («conditional_rule.product-c-space» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact888 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic18 _ _ _ Shared02.fact1224 Shared03.fact812 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact889 : ¬(CompactSpace (sp53)) :=
  have _h1872 : Nonempty (sp70) := condition32
  have _h1873 : Nonempty TopologyByExample.SpecRealSpace := condition852
  propLogic26 _ _ _ Shared00.fact347 («conditional_rule.product-compact» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact890 : LocallyCompactSpace (sp53) :=
  propLogic18 _ _ _ Shared02.fact1223 Shared03.fact797 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact891 : ¬(PrespectralSpace (sp53)) :=
  have _h1878 : Nonempty (sp70) := condition32
  have _h1879 : Nonempty TopologyByExample.SpecRealSpace := condition852
  propLogic26 _ _ _ Shared00.fact336 («conditional_rule.product-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact892 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h1882 : Nonempty (sp70) := condition32
  have _h1883 : Nonempty TopologyByExample.SpecRealSpace := condition852
  propLogic62 _ _ _ _ _ Shared00.fact344 («conditional_rule.product-coherent-transfers» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact893 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h1886 : Nonempty (sp70) := condition32
  have _h1887 : Nonempty TopologyByExample.SpecRealSpace := condition852
  propLogic26 _ _ _ Shared00.fact355 («conditional_rule.product-noetherian» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact894 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h1890 : Nonempty (sp70) := condition32
  have _h1891 : Nonempty TopologyByExample.SpecRealSpace := condition852
  propLogic26 _ _ _ Shared00.fact362 («conditional_rule.product-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact895 : ¬(Finite (sp53)) :=
  have _h1894 : Nonempty (sp70) := condition32
  have _h1895 : Nonempty TopologyByExample.SpecRealSpace := condition852
  propLogic26 _ _ _ Shared00.fact356 («conditional_rule.product-finite» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact896 : ¬(Countable (sp53)) :=
  have _h1898 : Nonempty (sp70) := condition32
  have _h1899 : Nonempty TopologyByExample.SpecRealSpace := condition852
  propLogic26 _ _ _ Shared00.fact353 («conditional_rule.product-countable» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact897 : ¬(FirstCountableTopology (sp53)) :=
  have _h1902 : Nonempty (sp70) := condition32
  propLogic15 _ _ Shared03.fact964 («conditional_rule.product-first-countable-second-factor» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact898 : ¬(SecondCountableTopology (sp53)) :=
  have _h1905 : Nonempty (sp70) := condition32
  propLogic15 _ _ Shared03.fact971 («conditional_rule.product-second-countable-second-factor» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact899 : BaireSpace (sp53) :=
  have _h1908 : Nonempty (sp70) := condition32
  have _h1909 : Nonempty TopologyByExample.SpecRealSpace := condition852
  propLogic61 _ _ _ _ _ _ _ Shared00.fact340 Shared03.fact797 Shared03.fact799 («conditional_rule.product-baire-transfers» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact900 : T0Space (sp53) :=
  propLogic18 _ _ _ Shared02.fact1237 Shared03.fact818 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact901 : TopologyByExample.TDSpace (sp46) :=
  propLogic18 _ _ _ fact29 Shared03.fact369 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition902 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1917 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1917
private theorem fact903 : ¬(T1Space (sp46)) :=
  have _h1916 : Nonempty (sp69) := condition826
  have _h1918 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic35 _ _ _ Shared03.fact370 («conditional_rule.product-t1» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact904 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1921 : Nonempty (sp69) := condition826
  have _h1922 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic80 _ _ _ Shared03.fact364 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact905 : ¬(T2Space (sp46)) :=
  have _h1925 : Nonempty (sp69) := condition826
  have _h1926 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic35 _ _ _ Shared03.fact371 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact906 : TopologyByExample.DSpace (sp69) :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp69)))
private theorem fact907 : TopologyByExample.DSpace (sp46) :=
  propLogic18 _ _ _ fact906 Shared03.fact361 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact908 : TopologyByExample.SoberSpace (sp69) :=
  propLogic52 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact909 : TopologyByExample.SoberSpace (sp46) :=
  propLogic18 _ _ _ fact908 Shared03.fact367 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact910 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic3 _ _ fact909 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp46)))
private theorem fact911 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h1939 : Nonempty (sp69) := condition826
  have _h1940 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ fact47 («conditional_rule.product-alexandrov» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact912 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h1943 : Nonempty (sp69) := condition826
  have _h1944 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic36 _ _ _ _ _ fact49 («conditional_rule.product-scott-transfers» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact913 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h1947 : Nonempty (sp69) := condition826
  have _h1948 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ fact60 («conditional_rule.product-b-space» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact914 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h1951 : Nonempty (sp69) := condition826
  have _h1952 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ fact62 («conditional_rule.product-c-space» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact915 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic18 _ _ _ fact69 Shared03.fact359 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact916 : CompactSpace (sp46) :=
  propLogic18 _ _ _ fact66 Shared03.fact356 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact917 : LocallyCompactSpace (sp46) :=
  propLogic18 _ _ _ fact68 Shared03.fact358 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact918 : ¬(PrespectralSpace (sp46)) :=
  have _h1961 : Nonempty (sp69) := condition826
  have _h1962 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ fact59 («conditional_rule.product-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact919 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  have _h1965 : Nonempty (sp69) := condition826
  have _h1966 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic30 _ _ _ _ _ Shared03.fact355 («conditional_rule.product-coherent-transfers» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact920 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  have _h1969 : Nonempty (sp69) := condition826
  have _h1970 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ fact82 («conditional_rule.product-noetherian» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact921 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1973 : Nonempty (sp69) := condition826
  have _h1974 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ fact58 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact922 : ¬(Finite (sp46)) :=
  have _h1977 : Nonempty (sp69) := condition826
  have _h1978 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ fact86 («conditional_rule.product-finite» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact923 : ¬(Countable (sp46)) :=
  have _h1981 : Nonempty (sp69) := condition826
  have _h1982 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ fact91 («conditional_rule.product-countable» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact924 : ¬(FirstCountableTopology (sp46)) :=
  have _h1985 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic15 _ _ fact96 («conditional_rule.product-first-countable-first-factor» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact925 : ¬(SecondCountableTopology (sp46)) :=
  have _h1988 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic15 _ _ fact99 («conditional_rule.product-second-countable-first-factor» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact926 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic18 _ _ _ fact26 fact64 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
private theorem fact927 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic18 _ _ _ fact926 fact64 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact928 : BaireSpace (sp69) :=
  propLogic49 _ _ fact927 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact929 : BaireSpace (sp46) :=
  have _h1997 : Nonempty (sp69) := condition826
  have _h1998 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic61 _ _ _ _ _ _ _ fact928 Shared03.fact358 Shared03.fact373 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact930 : T0Space (sp46) :=
  propLogic18 _ _ _ fact104 Shared03.fact368 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact931 : TopologyByExample.TDSpace (sp57) :=
  propLogic34 _ _ fact29 («conditional_rule.open-extension-t-d» (X := (sp69)))
private theorem fact932 : ¬(T1Space (sp57)) :=
  have _h2005 : Nonempty (sp69) := condition826
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact933 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h2008 : Nonempty (sp69) := condition826
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact934 : ¬(T2Space (sp57)) :=
  have _h2011 : Nonempty (sp69) := condition826
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact935 : TopologyByExample.DSpace (sp57) :=
  propLogic34 _ _ fact906 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact936 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic54 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact937 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic34 _ _ fact936 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact938 : TopologyByExample.SoberSpace (sp57) :=
  propLogic34 _ _ fact908 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact939 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic29 _ _ fact47 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact940 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic29 _ _ fact49 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact941 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic29 _ _ fact60 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact942 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic29 _ _ fact62 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact943 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic34 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact944 : CompactSpace (sp57) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact945 : LocallyCompactSpace (sp57) :=
  propLogic34 _ _ fact68 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact946 : ¬(PrespectralSpace (sp57)) :=
  propLogic29 _ _ fact59 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact947 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic50 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact948 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic34 _ _ fact947 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact949 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic29 _ _ fact82 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact950 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h2044 : Nonempty (sp69) := condition826
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact951 : ¬(Finite (sp57)) :=
  propLogic29 _ _ fact86 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact952 : ¬(Countable (sp57)) :=
  propLogic29 _ _ fact91 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact953 : ¬(FirstCountableTopology (sp57)) :=
  propLogic29 _ _ fact96 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact954 : ¬(SecondCountableTopology (sp57)) :=
  propLogic29 _ _ fact99 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact955 : BaireSpace (sp57) :=
  propLogic34 _ _ fact928 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact956 : T0Space (sp57) :=
  propLogic34 _ _ fact104 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact957 : T2Space (sp69) :=
  propLogic107 _ _ _ fact26 fact64 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact958 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic29 _ _ Shared02.fact514 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition959 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := by
  have h2064 : Nonempty TopologyByExample.LongRay := condition335
  let : Nonempty TopologyByExample.LongRay := h2064
  have h2063 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := inferInstance
  exact h2063
private theorem fact960 : ¬(T1Space (sp8)) :=
  have _h2065 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition959
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact961 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2068 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition959
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact962 : ¬(T2Space (sp8)) :=
  have _h2071 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition959
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact963 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic29 _ _ Shared02.fact486 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact964 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic29 _ _ Shared02.fact522 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact965 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic29 _ _ Shared02.fact510 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact966 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic25 _ _ Shared02.fact458 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact967 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic37 _ _ _ Shared02.fact502 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact968 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic29 _ _ Shared02.fact460 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact969 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic29 _ _ Shared02.fact462 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact970 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic34 _ _ Shared02.fact480 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact971 : ¬(CompactSpace (sp8)) :=
  propLogic29 _ _ Shared01.fact1154 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact972 : LocallyCompactSpace (sp8) :=
  propLogic34 _ _ Shared02.fact498 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact973 : ¬(PrespectralSpace (sp8)) :=
  propLogic29 _ _ Shared02.fact471 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact974 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic29 _ _ Shared02.fact468 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact975 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic29 _ _ Shared02.fact500 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact976 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2100 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition959
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact977 : ¬(Finite (sp8)) :=
  propLogic29 _ _ Shared02.fact488 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact978 : ¬(Countable (sp8)) :=
  propLogic29 _ _ Shared02.fact482 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact979 : FirstCountableTopology (sp8) :=
  propLogic34 _ _ Shared02.fact495 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact980 : ¬(SecondCountableTopology (sp8)) :=
  propLogic29 _ _ Shared02.fact504 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact981 : BaireSpace (sp8) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact982 : T0Space (sp8) :=
  propLogic34 _ _ Shared02.fact519 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact983 : TopologyByExample.TDSpace (sp17) :=
  propLogic34 _ _ fact214 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition984 : Nonempty (sp40) := by
  have h2118 : Nonempty TopologyByExample.LongRay := condition335
  let : Nonempty TopologyByExample.LongRay := h2118
  have h2117 : Nonempty (sp40) := inferInstance
  exact h2117
private theorem fact985 : ¬(T1Space (sp17)) :=
  have _h2119 : Nonempty (sp40) := condition984
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact986 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2122 : Nonempty (sp40) := condition984
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact987 : ¬(T2Space (sp17)) :=
  have _h2125 : Nonempty (sp40) := condition984
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact988 : TopologyByExample.DSpace (sp17) :=
  propLogic34 _ _ fact218 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact989 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic29 _ _ fact219 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact990 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic29 _ _ fact220 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact991 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic25 _ _ fact221 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact992 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic37 _ _ _ fact222 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact993 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic29 _ _ fact223 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact994 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic29 _ _ fact224 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact995 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic34 _ _ fact225 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact996 : ¬(CompactSpace (sp17)) :=
  propLogic29 _ _ fact226 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact997 : LocallyCompactSpace (sp17) :=
  propLogic34 _ _ fact227 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact998 : ¬(PrespectralSpace (sp17)) :=
  propLogic29 _ _ fact228 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact999 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic29 _ _ fact229 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1000 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic29 _ _ fact230 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1001 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2154 : Nonempty (sp40) := condition984
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1002 : ¬(Finite (sp17)) :=
  propLogic29 _ _ fact232 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1003 : ¬(Countable (sp17)) :=
  propLogic29 _ _ fact233 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1004 : FirstCountableTopology (sp17) :=
  propLogic34 _ _ fact234 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1005 : ¬(SecondCountableTopology (sp17)) :=
  propLogic29 _ _ fact235 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1006 : BaireSpace (sp17) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1007 : T0Space (sp17) :=
  propLogic34 _ _ fact237 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1008 : TopologyByExample.TDSpace (sp54) :=
  propLogic18 _ _ _ Shared02.fact361 Shared03.fact369 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1009 : ¬(T1Space (sp54)) :=
  have _h2171 : Nonempty TopologyByExample.LongRay := condition335
  have _h2172 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic35 _ _ _ Shared03.fact370 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1010 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2175 : Nonempty TopologyByExample.LongRay := condition335
  have _h2176 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic80 _ _ _ Shared03.fact364 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1011 : ¬(T2Space (sp54)) :=
  have _h2179 : Nonempty TopologyByExample.LongRay := condition335
  have _h2180 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic35 _ _ _ Shared03.fact371 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1012 : TopologyByExample.DSpace (sp54) :=
  propLogic18 _ _ _ Shared02.fact370 Shared03.fact361 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1013 : TopologyByExample.SoberSpace (sp54) :=
  propLogic18 _ _ _ Shared02.fact376 Shared03.fact367 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1014 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic3 _ _ fact1013 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact1015 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h2189 : Nonempty TopologyByExample.LongRay := condition335
  have _h2190 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ Shared02.fact348 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1016 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h2193 : Nonempty TopologyByExample.LongRay := condition335
  have _h2194 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic36 _ _ _ _ _ Shared02.fact374 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1017 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h2197 : Nonempty TopologyByExample.LongRay := condition335
  have _h2198 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ Shared02.fact355 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1018 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h2201 : Nonempty TopologyByExample.LongRay := condition335
  have _h2202 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ Shared02.fact362 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1019 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic18 _ _ _ Shared02.fact366 Shared03.fact359 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1020 : ¬(CompactSpace (sp54)) :=
  have _h2207 : Nonempty TopologyByExample.LongRay := condition335
  have _h2208 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ Shared02.fact364 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1021 : LocallyCompactSpace (sp54) :=
  propLogic18 _ _ _ Shared02.fact365 Shared03.fact358 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1022 : ¬(PrespectralSpace (sp54)) :=
  have _h2213 : Nonempty TopologyByExample.LongRay := condition335
  have _h2214 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ Shared02.fact354 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1023 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h2217 : Nonempty TopologyByExample.LongRay := condition335
  have _h2218 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic30 _ _ _ _ _ Shared03.fact355 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1024 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h2221 : Nonempty TopologyByExample.LongRay := condition335
  have _h2222 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ Shared02.fact373 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1025 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2225 : Nonempty TopologyByExample.LongRay := condition335
  have _h2226 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ Shared02.fact353 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1026 : ¬(Finite (sp54)) :=
  have _h2229 : Nonempty TopologyByExample.LongRay := condition335
  have _h2230 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ Shared02.fact371 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1027 : ¬(Countable (sp54)) :=
  have _h2233 : Nonempty TopologyByExample.LongRay := condition335
  have _h2234 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic26 _ _ _ Shared02.fact369 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1028 : FirstCountableTopology (sp54) :=
  propLogic18 _ _ _ Shared02.fact372 Shared03.fact363 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1029 : ¬(SecondCountableTopology (sp54)) :=
  have _h2239 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic15 _ _ Shared02.fact375 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1030 : BaireSpace (sp54) :=
  have _h2242 : Nonempty TopologyByExample.LongRay := condition335
  have _h2243 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition902
  propLogic61 _ _ _ _ _ _ _ Shared02.fact360 Shared03.fact358 Shared03.fact373 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1031 : T0Space (sp54) :=
  propLogic18 _ _ _ Shared02.fact377 Shared03.fact368 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1032 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic16 _ _ Shared02.fact515 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1033 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic16 _ _ Shared02.fact487 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1034 : ¬(T1Space (sp0)) :=
  propLogic2 _ _ fact1033 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp0)))
private theorem fact1035 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic16 _ _ Shared02.fact469 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1036 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic2 _ _ fact1035 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1037 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1038 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  have _h2262 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition959
  propLogic20 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1039 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic15 _ _ fact1038 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1040 : ¬(T2Space (sp0)) :=
  propLogic23 _ _ _ fact1037 fact1039 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1041 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic16 _ _ Shared02.fact523 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1042 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic16 _ _ Shared02.fact511 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1043 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic15 _ _ Shared02.fact459 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1044 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic98 _ _ _ Shared02.fact503 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1045 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic16 _ _ Shared02.fact461 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1046 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic16 _ _ Shared02.fact463 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1047 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic19 _ _ Shared02.fact481 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1048 : CompactSpace (sp0) :=
  propLogic19 _ _ Shared02.fact470 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1049 : LocallyCompactSpace (sp0) :=
  propLogic19 _ _ Shared02.fact499 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1050 : ¬(PrespectralSpace (sp0)) :=
  propLogic16 _ _ Shared02.fact472 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1051 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic16 _ _ Shared02.fact501 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1052 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic23 _ _ _ fact1049 fact1050 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp0)))
private theorem fact1053 : ¬(Finite (sp0)) :=
  propLogic16 _ _ Shared02.fact489 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1054 : ¬(Countable (sp0)) :=
  propLogic16 _ _ Shared02.fact483 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1055 : FirstCountableTopology (sp0) :=
  propLogic19 _ _ Shared02.fact496 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1056 : ¬(SecondCountableTopology (sp0)) :=
  propLogic16 _ _ Shared02.fact505 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1057 : BaireSpace (sp0) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1058 : T0Space (sp0) :=
  propLogic19 _ _ Shared02.fact520 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact1059 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic29 _ _ fact238 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1060 : ¬(T1Space (sp36)) :=
  have _h2305 : Nonempty (sp63) := condition336
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1061 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h2308 : Nonempty (sp63) := condition336
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1062 : ¬(T2Space (sp36)) :=
  have _h2311 : Nonempty (sp63) := condition336
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1063 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic29 _ _ fact242 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1064 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic29 _ _ fact243 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1065 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic29 _ _ fact244 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1066 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic25 _ _ fact245 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1067 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic37 _ _ _ fact246 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1068 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic29 _ _ fact247 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1069 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic29 _ _ fact248 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1070 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic34 _ _ fact249 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1071 : ¬(CompactSpace (sp36)) :=
  propLogic29 _ _ fact250 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1072 : LocallyCompactSpace (sp36) :=
  propLogic34 _ _ fact251 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1073 : ¬(PrespectralSpace (sp36)) :=
  propLogic29 _ _ fact252 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1074 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic34 _ _ fact253 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1075 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic29 _ _ fact254 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1076 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h2340 : Nonempty (sp63) := condition336
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1077 : ¬(Finite (sp36)) :=
  propLogic29 _ _ fact256 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1078 : ¬(Countable (sp36)) :=
  propLogic29 _ _ fact257 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1079 : FirstCountableTopology (sp36) :=
  propLogic34 _ _ fact258 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1080 : ¬(SecondCountableTopology (sp36)) :=
  propLogic29 _ _ fact259 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1081 : BaireSpace (sp36) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1082 : T0Space (sp36) :=
  propLogic34 _ _ fact261 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1083 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic29 _ _ fact262 («conditional_rule.closed-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1084 : Nonempty (sp43) := by
  have h2358 : Nonempty TopologyByExample.LongRay := condition335
  let : Nonempty TopologyByExample.LongRay := h2358
  have h2357 : Nonempty (sp43) := inferInstance
  exact h2357
private theorem fact1085 : ¬(T1Space (sp21)) :=
  have _h2359 : Nonempty (sp43) := condition1084
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact1086 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h2362 : Nonempty (sp43) := condition1084
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact1087 : ¬(T2Space (sp21)) :=
  have _h2365 : Nonempty (sp43) := condition1084
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact1088 : TopologyByExample.DSpace (sp21) :=
  propLogic34 _ _ fact266 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1089 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic29 _ _ fact267 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1090 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic29 _ _ fact268 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1091 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic25 _ _ fact269 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1092 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic37 _ _ _ fact270 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1093 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic29 _ _ fact271 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1094 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic29 _ _ fact272 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1095 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic34 _ _ fact273 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1096 : ¬(CompactSpace (sp21)) :=
  propLogic29 _ _ fact274 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1097 : LocallyCompactSpace (sp21) :=
  propLogic34 _ _ fact275 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1098 : ¬(PrespectralSpace (sp21)) :=
  propLogic29 _ _ fact276 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1099 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic34 _ _ fact277 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1100 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic29 _ _ fact278 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1101 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2394 : Nonempty (sp43) := condition1084
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact1102 : ¬(Finite (sp21)) :=
  propLogic29 _ _ fact280 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1103 : ¬(Countable (sp21)) :=
  propLogic29 _ _ fact281 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1104 : FirstCountableTopology (sp21) :=
  propLogic34 _ _ fact282 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1105 : ¬(SecondCountableTopology (sp21)) :=
  propLogic29 _ _ fact283 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1106 : BaireSpace (sp21) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1107 : T0Space (sp21) :=
  propLogic34 _ _ fact285 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1108 : TopologyByExample.TDSpace (sp47) :=
  propLogic34 _ _ fact310 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1109 : ¬(T1Space (sp47)) :=
  have _h2411 : Nonempty (sp68) := condition361
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1110 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h2414 : Nonempty (sp68) := condition361
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1111 : ¬(T2Space (sp47)) :=
  have _h2417 : Nonempty (sp68) := condition361
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1112 : TopologyByExample.DSpace (sp47) :=
  propLogic34 _ _ fact314 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1113 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic29 _ _ fact315 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1114 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic29 _ _ fact316 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1115 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic25 _ _ fact317 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1116 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic37 _ _ _ fact318 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1117 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic29 _ _ fact319 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1118 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic29 _ _ fact320 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1119 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic34 _ _ fact321 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1120 : ¬(CompactSpace (sp47)) :=
  propLogic29 _ _ fact322 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1121 : LocallyCompactSpace (sp47) :=
  propLogic34 _ _ fact323 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1122 : ¬(PrespectralSpace (sp47)) :=
  propLogic29 _ _ fact324 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1123 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic34 _ _ fact325 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1124 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic29 _ _ fact326 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1125 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h2446 : Nonempty (sp68) := condition361
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1126 : ¬(Finite (sp47)) :=
  propLogic29 _ _ fact328 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1127 : ¬(Countable (sp47)) :=
  propLogic29 _ _ fact329 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1128 : FirstCountableTopology (sp47) :=
  propLogic34 _ _ fact330 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1129 : ¬(SecondCountableTopology (sp47)) :=
  propLogic29 _ _ fact331 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1130 : BaireSpace (sp47) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1131 : T0Space (sp47) :=
  propLogic34 _ _ fact333 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1132 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic35 _ _ _ Shared03.fact113 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1133 : ¬(T1Space (sp60)) :=
  propLogic35 _ _ _ Shared03.fact754 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1134 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic35 _ _ _ Shared03.fact1094 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1135 : ¬(T2Space (sp60)) :=
  propLogic35 _ _ _ Shared03.fact1105 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1136 : TopologyByExample.DSpace (sp60) :=
  propLogic55 _ _ _ Shared02.fact370 Shared03.fact740 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1137 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic55 _ _ _ Shared02.fact378 Shared02.fact616 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1138 : TopologyByExample.SoberSpace (sp60) :=
  propLogic55 _ _ _ Shared02.fact376 Shared02.fact615 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1139 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic26 _ _ _ Shared02.fact348 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1140 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic26 _ _ _ Shared02.fact374 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1141 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic26 _ _ _ Shared02.fact355 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1142 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic26 _ _ _ Shared02.fact362 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1143 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic55 _ _ _ Shared02.fact366 Shared03.fact149 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1144 : ¬(CompactSpace (sp60)) :=
  propLogic26 _ _ _ Shared02.fact364 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1145 : LocallyCompactSpace (sp60) :=
  propLogic55 _ _ _ Shared02.fact365 Shared03.fact148 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1146 : ¬(PrespectralSpace (sp60)) :=
  propLogic26 _ _ _ Shared02.fact354 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1147 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic55 _ _ _ Shared02.fact363 Shared03.fact131 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1148 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic26 _ _ _ Shared02.fact373 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1149 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic26 _ _ _ Shared02.fact353 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1150 : ¬(Finite (sp60)) :=
  propLogic26 _ _ _ Shared02.fact371 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1151 : ¬(Countable (sp60)) :=
  propLogic26 _ _ _ Shared02.fact369 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1152 : FirstCountableTopology (sp60) :=
  propLogic55 _ _ _ Shared02.fact372 Shared03.fact744 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1153 : ¬(SecondCountableTopology (sp60)) :=
  propLogic26 _ _ _ Shared02.fact375 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1154 : BaireSpace (sp60) :=
  propLogic55 _ _ _ Shared02.fact360 Shared01.fact389 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1155 : T0Space (sp60) :=
  propLogic55 _ _ _ Shared02.fact377 Shared03.fact112 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1156 : TopologyByExample.TDSpace (sp65) :=
  propLogic19 _ _ Shared02.fact361 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1157 : ¬(T1Space (sp65)) :=
  have _h2511 : Nonempty TopologyByExample.LongRay := condition335
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1158 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h2514 : Nonempty TopologyByExample.LongRay := condition335
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1159 : ¬(T2Space (sp65)) :=
  have _h2517 : Nonempty TopologyByExample.LongRay := condition335
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1160 : TopologyByExample.DSpace (sp65) :=
  propLogic19 _ _ Shared02.fact370 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1161 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic19 _ _ Shared02.fact378 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1162 : TopologyByExample.SoberSpace (sp65) :=
  propLogic19 _ _ Shared02.fact376 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1163 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic15 _ _ Shared02.fact348 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1164 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic98 _ _ _ Shared02.fact374 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1165 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic16 _ _ Shared02.fact355 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1166 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic16 _ _ Shared02.fact362 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1167 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic19 _ _ Shared02.fact366 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1168 : ¬(CompactSpace (sp65)) :=
  propLogic16 _ _ Shared02.fact364 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1169 : LocallyCompactSpace (sp65) :=
  propLogic19 _ _ Shared02.fact365 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1170 : ¬(PrespectralSpace (sp65)) :=
  propLogic16 _ _ Shared02.fact354 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1171 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic19 _ _ Shared02.fact363 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1172 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic16 _ _ Shared02.fact373 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1173 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h2546 : Nonempty TopologyByExample.LongRay := condition335
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1174 : ¬(Finite (sp65)) :=
  propLogic16 _ _ Shared02.fact371 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1175 : ¬(Countable (sp65)) :=
  propLogic16 _ _ Shared02.fact369 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1176 : FirstCountableTopology (sp65) :=
  propLogic19 _ _ Shared02.fact372 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1177 : ¬(SecondCountableTopology (sp65)) :=
  propLogic16 _ _ Shared02.fact375 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1178 : BaireSpace (sp65) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1179 : T0Space (sp65) :=
  propLogic19 _ _ Shared02.fact377 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1180 : TopologyByExample.TDSpace (sp66) :=
  propLogic34 _ _ Shared02.fact361 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1181 : ¬(T1Space (sp66)) :=
  have _h2563 : Nonempty TopologyByExample.LongRay := condition335
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1182 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h2566 : Nonempty TopologyByExample.LongRay := condition335
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1183 : ¬(T2Space (sp66)) :=
  have _h2569 : Nonempty TopologyByExample.LongRay := condition335
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1184 : TopologyByExample.DSpace (sp66) :=
  propLogic34 _ _ Shared02.fact370 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1185 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic34 _ _ Shared02.fact378 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1186 : TopologyByExample.SoberSpace (sp66) :=
  propLogic34 _ _ Shared02.fact376 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1187 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic29 _ _ Shared02.fact348 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1188 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic29 _ _ Shared02.fact374 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1189 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic29 _ _ Shared02.fact355 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1190 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic29 _ _ Shared02.fact362 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1191 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic34 _ _ Shared02.fact366 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1192 : CompactSpace (sp66) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1193 : LocallyCompactSpace (sp66) :=
  propLogic34 _ _ Shared02.fact365 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1194 : ¬(PrespectralSpace (sp66)) :=
  propLogic29 _ _ Shared02.fact354 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1195 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic34 _ _ Shared02.fact363 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1196 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic29 _ _ Shared02.fact373 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1197 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h2598 : Nonempty TopologyByExample.LongRay := condition335
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1198 : ¬(Finite (sp66)) :=
  propLogic29 _ _ Shared02.fact371 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1199 : ¬(Countable (sp66)) :=
  propLogic29 _ _ Shared02.fact369 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1200 : FirstCountableTopology (sp66) :=
  propLogic34 _ _ Shared02.fact372 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1201 : ¬(SecondCountableTopology (sp66)) :=
  propLogic29 _ _ Shared02.fact375 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1202 : BaireSpace (sp66) :=
  propLogic34 _ _ Shared02.fact360 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1203 : T0Space (sp66) :=
  propLogic34 _ _ Shared02.fact377 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1204 : TopologyByExample.TDSpace (sp25) :=
  propLogic32 _ _ _ Shared01.fact380 Shared01.fact821 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1205 : ¬(T1Space (sp25)) :=
  propLogic27 _ _ _ Shared01.fact824 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1206 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic27 _ _ _ Shared01.fact812 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1207 : ¬(T2Space (sp25)) :=
  propLogic27 _ _ _ Shared01.fact825 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1208 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic27 _ _ _ Shared01.fact808 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1209 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic27 _ _ _ Shared01.fact826 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1210 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic27 _ _ _ Shared01.fact819 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1211 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic31 _ _ _ Shared01.fact353 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1212 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic31 _ _ _ Shared01.fact381 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1213 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic31 _ _ _ Shared01.fact359 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1214 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic31 _ _ _ Shared01.fact358 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1215 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic31 _ _ _ Shared01.fact370 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1216 : ¬(CompactSpace (sp25)) :=
  propLogic31 _ _ _ Shared01.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1217 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic31 _ _ _ Shared01.fact357 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1218 : ¬(PrespectralSpace (sp25)) :=
  propLogic31 _ _ _ Shared01.fact366 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1219 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic27 _ _ _ Shared01.fact806 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1220 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic31 _ _ _ Shared01.fact379 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1221 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic31 _ _ _ Shared01.fact384 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1222 : ¬(Finite (sp25)) :=
  propLogic31 _ _ _ Shared01.fact376 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1223 : ¬(Countable (sp25)) :=
  propLogic31 _ _ _ Shared01.fact373 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1224 : FirstCountableTopology (sp25) :=
  propLogic32 _ _ _ Shared01.fact378 Shared01.fact811 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1225 : SecondCountableTopology (sp25) :=
  propLogic32 _ _ _ Shared01.fact377 Shared01.fact815 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1226 : BaireSpace (sp25) :=
  propLogic32 _ _ _ Shared01.fact360 Shared01.fact805 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1227 : T0Space (sp25) :=
  propLogic32 _ _ _ Shared01.fact382 Shared01.fact822 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1228 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic27 _ _ _ Shared02.fact921 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1229 : ¬(T1Space (sp33)) :=
  propLogic27 _ _ _ Shared02.fact924 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1230 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic27 _ _ _ Shared02.fact912 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1231 : ¬(T2Space (sp33)) :=
  propLogic27 _ _ _ Shared02.fact926 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1232 : TopologyByExample.DSpace (sp33) :=
  propLogic32 _ _ _ Shared01.fact374 Shared02.fact907 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1233 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic32 _ _ _ Shared01.fact383 Shared02.fact927 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1234 : TopologyByExample.SoberSpace (sp33) :=
  propLogic32 _ _ _ Shared01.fact369 Shared02.fact920 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1235 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic31 _ _ _ Shared01.fact353 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1236 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic31 _ _ _ Shared01.fact381 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1237 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic31 _ _ _ Shared01.fact359 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1238 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic31 _ _ _ Shared01.fact358 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1239 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic31 _ _ _ Shared01.fact370 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1240 : ¬(CompactSpace (sp33)) :=
  propLogic31 _ _ _ Shared01.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1241 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic31 _ _ _ Shared01.fact357 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1242 : ¬(PrespectralSpace (sp33)) :=
  propLogic31 _ _ _ Shared01.fact366 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1243 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic27 _ _ _ Shared02.fact899 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1244 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic31 _ _ _ Shared01.fact379 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1245 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic31 _ _ _ Shared01.fact384 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1246 : ¬(Finite (sp33)) :=
  propLogic31 _ _ _ Shared01.fact376 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1247 : ¬(Countable (sp33)) :=
  propLogic31 _ _ _ Shared01.fact373 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1248 : FirstCountableTopology (sp33) :=
  propLogic32 _ _ _ Shared01.fact378 Shared02.fact910 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1249 : SecondCountableTopology (sp33) :=
  propLogic32 _ _ _ Shared01.fact377 Shared02.fact918 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1250 : BaireSpace (sp33) :=
  propLogic32 _ _ _ Shared01.fact360 Shared02.fact895 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1251 : T0Space (sp33) :=
  propLogic32 _ _ _ Shared01.fact382 Shared02.fact922 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1252 : TopologyByExample.TDSpace (sp7) :=
  propLogic34 _ _ fact1204 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1253 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2713 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1254 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2714 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1253
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2714
  have h2715 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition485
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2715
  have h2712 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2712
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1255 : Nonempty (sp25) := by
  have h2716 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1254
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2716
  have h2711 : Nonempty (sp25) := inferInstance
  exact h2711
private theorem fact1256 : ¬(T1Space (sp7)) :=
  have _h2717 : Nonempty (sp25) := condition1255
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact1257 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2720 : Nonempty (sp25) := condition1255
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact1258 : ¬(T2Space (sp7)) :=
  have _h2723 : Nonempty (sp25) := condition1255
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact1259 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic29 _ _ fact1208 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact1260 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic29 _ _ fact1209 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact1261 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic29 _ _ fact1210 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact1262 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic29 _ _ fact1211 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact1263 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic29 _ _ fact1212 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact1264 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic29 _ _ fact1213 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact1265 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic29 _ _ fact1214 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact1266 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic29 _ _ fact1215 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact1267 : CompactSpace (sp7) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact1268 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic29 _ _ fact1217 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact1269 : ¬(PrespectralSpace (sp7)) :=
  propLogic29 _ _ fact1218 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact1270 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic29 _ _ fact1219 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact1271 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic29 _ _ fact1220 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact1272 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2752 : Nonempty (sp25) := condition1255
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1273 : ¬(Finite (sp7)) :=
  propLogic29 _ _ fact1222 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact1274 : ¬(Countable (sp7)) :=
  propLogic29 _ _ fact1223 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact1275 : FirstCountableTopology (sp7) :=
  propLogic34 _ _ fact1224 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact1276 : SecondCountableTopology (sp7) :=
  propLogic34 _ _ fact1225 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact1277 : BaireSpace (sp7) :=
  propLogic34 _ _ fact1226 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact1278 : T0Space (sp7) :=
  propLogic34 _ _ fact1227 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact1279 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic29 _ _ fact1228 («conditional_rule.open-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1280 : Nonempty TopologyByExample.Telophase := by
  have h2771 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2771
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1281 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2772 : Nonempty TopologyByExample.Telophase := condition1280
  let : Nonempty TopologyByExample.Telophase := h2772
  have h2773 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  let : Nonempty TopologyByExample.NatTopScottSpace := h2773
  have h2770 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2770
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1282 : Nonempty (sp33) := by
  have h2774 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1281
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2774
  have h2769 : Nonempty (sp33) := inferInstance
  exact h2769
private theorem fact1283 : ¬(T1Space (sp14)) :=
  have _h2775 : Nonempty (sp33) := condition1282
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact1284 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2778 : Nonempty (sp33) := condition1282
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact1285 : ¬(T2Space (sp14)) :=
  have _h2781 : Nonempty (sp33) := condition1282
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact1286 : TopologyByExample.DSpace (sp14) :=
  propLogic34 _ _ fact1232 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact1287 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic34 _ _ fact1233 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact1288 : TopologyByExample.SoberSpace (sp14) :=
  propLogic34 _ _ fact1234 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact1289 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic29 _ _ fact1235 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact1290 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic29 _ _ fact1236 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact1291 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic29 _ _ fact1237 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact1292 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic29 _ _ fact1238 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact1293 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic29 _ _ fact1239 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact1294 : CompactSpace (sp14) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact1295 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic29 _ _ fact1241 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact1296 : ¬(PrespectralSpace (sp14)) :=
  propLogic29 _ _ fact1242 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact1297 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic29 _ _ fact1243 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact1298 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic29 _ _ fact1244 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact1299 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2810 : Nonempty (sp33) := condition1282
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1300 : ¬(Finite (sp14)) :=
  propLogic29 _ _ fact1246 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact1301 : ¬(Countable (sp14)) :=
  propLogic29 _ _ fact1247 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact1302 : FirstCountableTopology (sp14) :=
  propLogic34 _ _ fact1248 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact1303 : SecondCountableTopology (sp14) :=
  propLogic34 _ _ fact1249 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact1304 : BaireSpace (sp14) :=
  propLogic34 _ _ fact1250 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact1305 : T0Space (sp14) :=
  propLogic34 _ _ fact1251 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact1306 : TopologyByExample.TDSpace (sp27) :=
  propLogic34 _ _ fact30 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1307 : Nonempty (sp52) := by
  have h2828 : Nonempty (sp70) := condition32
  let : Nonempty (sp70) := h2828
  have h2829 : Nonempty TopologyByExample.NatUpperSpace := condition33
  let : Nonempty TopologyByExample.NatUpperSpace := h2829
  have h2827 : Nonempty (sp52) := inferInstance
  exact h2827
private theorem fact1308 : ¬(T1Space (sp27)) :=
  have _h2830 : Nonempty (sp52) := condition1307
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1309 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h2833 : Nonempty (sp52) := condition1307
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1310 : ¬(T2Space (sp27)) :=
  have _h2836 : Nonempty (sp52) := condition1307
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1311 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic29 _ _ fact40 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1312 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic29 _ _ fact42 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1313 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic29 _ _ fact44 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1314 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic25 _ _ fact385 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1315 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic37 _ _ _ fact386 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1316 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic29 _ _ fact387 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1317 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic29 _ _ fact388 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1318 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic34 _ _ fact70 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1319 : ¬(CompactSpace (sp27)) :=
  propLogic29 _ _ fact72 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1320 : LocallyCompactSpace (sp27) :=
  propLogic34 _ _ fact74 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1321 : ¬(PrespectralSpace (sp27)) :=
  propLogic29 _ _ fact389 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1322 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic29 _ _ fact77 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1323 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic29 _ _ fact390 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1324 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h2865 : Nonempty (sp52) := condition1307
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1325 : ¬(Finite (sp27)) :=
  propLogic29 _ _ fact392 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1326 : ¬(Countable (sp27)) :=
  propLogic29 _ _ fact393 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1327 : FirstCountableTopology (sp27) :=
  propLogic34 _ _ fact395 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1328 : SecondCountableTopology (sp27) :=
  propLogic34 _ _ fact397 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1329 : BaireSpace (sp27) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1330 : T0Space (sp27) :=
  propLogic34 _ _ fact105 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1331 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic29 _ _ fact398 («conditional_rule.closed-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1332 : Nonempty (sp31) := by
  have h2883 : Nonempty (sp70) := condition32
  let : Nonempty (sp70) := h2883
  have h2882 : Nonempty (sp31) := inferInstance
  exact h2882
private theorem fact1333 : ¬(T1Space (sp11)) :=
  have _h2884 : Nonempty (sp31) := condition1332
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1334 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2887 : Nonempty (sp31) := condition1332
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1335 : ¬(T2Space (sp11)) :=
  have _h2890 : Nonempty (sp31) := condition1332
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1336 : TopologyByExample.DSpace (sp11) :=
  propLogic34 _ _ fact402 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1337 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic29 _ _ fact403 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1338 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic29 _ _ fact404 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1339 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic25 _ _ fact405 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1340 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic37 _ _ _ fact406 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1341 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic29 _ _ fact407 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1342 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic29 _ _ fact408 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1343 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic34 _ _ fact409 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1344 : ¬(CompactSpace (sp11)) :=
  propLogic29 _ _ fact410 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1345 : LocallyCompactSpace (sp11) :=
  propLogic34 _ _ fact411 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1346 : ¬(PrespectralSpace (sp11)) :=
  propLogic29 _ _ fact412 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1347 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic29 _ _ fact413 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1348 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic29 _ _ fact414 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1349 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2919 : Nonempty (sp31) := condition1332
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1350 : ¬(Finite (sp11)) :=
  propLogic29 _ _ fact416 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1351 : ¬(Countable (sp11)) :=
  propLogic29 _ _ fact417 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1352 : FirstCountableTopology (sp11) :=
  propLogic34 _ _ fact418 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1353 : SecondCountableTopology (sp11) :=
  propLogic34 _ _ fact419 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1354 : BaireSpace (sp11) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1355 : T0Space (sp11) :=
  propLogic34 _ _ fact421 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1356 : ¬(TopologyByExample.TDSpace (sp50)) :=
  have _h2934 : Nonempty (sp70) := condition32
  have _h2935 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  propLogic35 _ _ _ Shared03.fact113 («conditional_rule.product-t-d» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1357 : ¬(T1Space (sp50)) :=
  have _h2938 : Nonempty (sp70) := condition32
  have _h2939 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  propLogic35 _ _ _ Shared03.fact754 («conditional_rule.product-t1» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1358 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h2942 : Nonempty (sp70) := condition32
  have _h2943 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  propLogic60 _ _ _ Shared00.fact357 («conditional_rule.product-kc-space-factors» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1359 : ¬(T2Space (sp50)) :=
  have _h2946 : Nonempty (sp70) := condition32
  have _h2947 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  propLogic26 _ _ _ Shared00.fact361 («conditional_rule.product-t2» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1360 : TopologyByExample.DSpace (sp50) :=
  propLogic18 _ _ _ Shared02.fact1232 Shared03.fact740 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1361 : TopologyByExample.SoberSpace (sp50) :=
  propLogic18 _ _ _ Shared00.fact359 Shared02.fact615 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1362 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic3 _ _ fact1361 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact1363 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h2956 : Nonempty (sp70) := condition32
  have _h2957 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  propLogic26 _ _ _ Shared00.fact338 («conditional_rule.product-alexandrov» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1364 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h2960 : Nonempty (sp70) := condition32
  have _h2961 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  propLogic36 _ _ _ _ _ Shared00.fact358 («conditional_rule.product-scott-transfers» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1365 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h2964 : Nonempty (sp70) := condition32
  have _h2965 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  propLogic26 _ _ _ Shared00.fact337 («conditional_rule.product-b-space» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1366 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h2968 : Nonempty (sp70) := condition32
  have _h2969 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  propLogic26 _ _ _ Shared00.fact343 («conditional_rule.product-c-space» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1367 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic18 _ _ _ Shared02.fact1224 Shared03.fact149 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1368 : ¬(CompactSpace (sp50)) :=
  have _h2974 : Nonempty (sp70) := condition32
  have _h2975 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  propLogic26 _ _ _ Shared00.fact347 («conditional_rule.product-compact» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1369 : LocallyCompactSpace (sp50) :=
  propLogic18 _ _ _ Shared02.fact1223 Shared03.fact148 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1370 : ¬(PrespectralSpace (sp50)) :=
  have _h2980 : Nonempty (sp70) := condition32
  have _h2981 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  propLogic26 _ _ _ Shared00.fact336 («conditional_rule.product-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1371 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h2984 : Nonempty (sp70) := condition32
  have _h2985 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  propLogic62 _ _ _ _ _ Shared00.fact344 («conditional_rule.product-coherent-transfers» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1372 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h2988 : Nonempty (sp70) := condition32
  have _h2989 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  propLogic26 _ _ _ Shared00.fact355 («conditional_rule.product-noetherian» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1373 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h2992 : Nonempty (sp70) := condition32
  have _h2993 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  propLogic26 _ _ _ Shared00.fact362 («conditional_rule.product-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1374 : ¬(Finite (sp50)) :=
  have _h2996 : Nonempty (sp70) := condition32
  have _h2997 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  propLogic26 _ _ _ Shared00.fact356 («conditional_rule.product-finite» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1375 : ¬(Countable (sp50)) :=
  have _h3000 : Nonempty (sp70) := condition32
  have _h3001 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  propLogic26 _ _ _ Shared00.fact353 («conditional_rule.product-countable» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1376 : FirstCountableTopology (sp50) :=
  propLogic18 _ _ _ fact394 Shared03.fact744 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1377 : SecondCountableTopology (sp50) :=
  propLogic18 _ _ _ fact396 Shared03.fact743 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1378 : BaireSpace (sp50) :=
  have _h3008 : Nonempty (sp70) := condition32
  have _h3009 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  propLogic61 _ _ _ _ _ _ _ Shared00.fact340 Shared03.fact148 Shared02.fact616 («conditional_rule.product-baire-transfers» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1379 : T0Space (sp50) :=
  propLogic18 _ _ _ Shared02.fact1237 Shared03.fact112 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1380 : TopologyByExample.TDSpace (sp55) :=
  propLogic19 _ _ Shared00.fact342 («conditional_rule.closed-extension-t-d» (X := (sp70)))
private theorem fact1381 : ¬(T1Space (sp55)) :=
  have _h3016 : Nonempty (sp70) := condition32
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact1382 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h3019 : Nonempty (sp70) := condition32
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact1383 : ¬(T2Space (sp55)) :=
  have _h3022 : Nonempty (sp70) := condition32
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact1384 : TopologyByExample.DSpace (sp55) :=
  propLogic19 _ _ Shared02.fact1232 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact1385 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic19 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact1386 : TopologyByExample.SoberSpace (sp55) :=
  propLogic19 _ _ Shared00.fact359 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact1387 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic15 _ _ Shared00.fact338 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact1388 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic98 _ _ _ Shared00.fact358 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact1389 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic16 _ _ Shared00.fact337 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact1390 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic16 _ _ Shared00.fact343 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact1391 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic19 _ _ Shared02.fact1224 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact1392 : ¬(CompactSpace (sp55)) :=
  propLogic16 _ _ Shared00.fact347 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact1393 : LocallyCompactSpace (sp55) :=
  propLogic19 _ _ Shared02.fact1223 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact1394 : ¬(PrespectralSpace (sp55)) :=
  propLogic16 _ _ Shared00.fact336 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact1395 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic16 _ _ Shared00.fact344 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact1396 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic16 _ _ Shared00.fact355 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact1397 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h3051 : Nonempty (sp70) := condition32
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1398 : ¬(Finite (sp55)) :=
  propLogic16 _ _ Shared00.fact356 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact1399 : ¬(Countable (sp55)) :=
  propLogic16 _ _ Shared00.fact353 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact1400 : FirstCountableTopology (sp55) :=
  propLogic19 _ _ fact394 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact1401 : SecondCountableTopology (sp55) :=
  propLogic19 _ _ fact396 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact1402 : BaireSpace (sp55) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact1403 : T0Space (sp55) :=
  propLogic19 _ _ Shared02.fact1237 («conditional_rule.closed-extension-t0» (X := (sp70)))
private theorem fact1404 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic29 _ _ fact470 («conditional_rule.closed-extension-t-d» (X := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1405 : Nonempty (CofiniteTopology ℕ) := by
  have h3071 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3071
  have h3070 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3071
    exact (inferInstance))
  exact h3070
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1406 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3072 : Nonempty (CofiniteTopology ℕ) := condition1405
  let : Nonempty (CofiniteTopology ℕ) := h3072
  have h3073 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  let : Nonempty TopologyByExample.NatTopScottSpace := h3073
  have h3069 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3069
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1407 : Nonempty (sp10) := by
  have h3074 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1406
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3074
  have h3068 : Nonempty (sp10) := inferInstance
  exact h3068
private theorem fact1408 : ¬(T1Space (sp1)) :=
  have _h3075 : Nonempty (sp10) := condition1407
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp10)))
private theorem fact1409 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3078 : Nonempty (sp10) := condition1407
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp10)))
private theorem fact1410 : ¬(T2Space (sp1)) :=
  have _h3081 : Nonempty (sp10) := condition1407
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp10)))
private theorem fact1411 : TopologyByExample.DSpace (sp1) :=
  propLogic34 _ _ fact475 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1412 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic29 _ _ fact476 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1413 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic29 _ _ fact477 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1414 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic25 _ _ fact478 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1415 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic37 _ _ _ fact479 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1416 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic29 _ _ fact480 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1417 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic29 _ _ fact481 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1418 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic34 _ _ fact483 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1419 : ¬(CompactSpace (sp1)) :=
  propLogic29 _ _ fact487 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1420 : LocallyCompactSpace (sp1) :=
  propLogic34 _ _ fact489 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1421 : PrespectralSpace (sp1) :=
  propLogic34 _ _ fact491 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1422 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic29 _ _ fact493 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1423 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic29 _ _ fact495 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1424 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3110 : Nonempty (sp10) := condition1407
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp10)))
private theorem fact1425 : ¬(Finite (sp1)) :=
  propLogic29 _ _ fact497 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1426 : ¬(Countable (sp1)) :=
  propLogic29 _ _ fact499 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1427 : FirstCountableTopology (sp1) :=
  propLogic34 _ _ fact501 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1428 : SecondCountableTopology (sp1) :=
  propLogic34 _ _ fact503 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1429 : BaireSpace (sp1) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1430 : T0Space (sp1) :=
  propLogic34 _ _ fact506 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1431 : TopologyByExample.TDSpace (sp13) :=
  propLogic34 _ _ fact507 («conditional_rule.closed-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1432 : Nonempty (sp34) := by
  have h3128 : Nonempty TopologyByExample.KhalimskyLine := condition484
  let : Nonempty TopologyByExample.KhalimskyLine := h3128
  have h3127 : Nonempty (sp34) := inferInstance
  exact h3127
private theorem fact1433 : ¬(T1Space (sp13)) :=
  have _h3129 : Nonempty (sp34) := condition1432
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact1434 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h3132 : Nonempty (sp34) := condition1432
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact1435 : ¬(T2Space (sp13)) :=
  have _h3135 : Nonempty (sp34) := condition1432
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact1436 : TopologyByExample.DSpace (sp13) :=
  propLogic34 _ _ fact511 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1437 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic29 _ _ fact512 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1438 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic29 _ _ fact513 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1439 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic25 _ _ fact514 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1440 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic37 _ _ _ fact515 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1441 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic29 _ _ fact516 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1442 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic29 _ _ fact517 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1443 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic34 _ _ fact518 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1444 : ¬(CompactSpace (sp13)) :=
  propLogic29 _ _ fact519 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1445 : LocallyCompactSpace (sp13) :=
  propLogic34 _ _ fact520 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1446 : PrespectralSpace (sp13) :=
  propLogic34 _ _ fact521 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1447 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic29 _ _ fact522 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1448 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic29 _ _ fact523 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1449 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h3164 : Nonempty (sp34) := condition1432
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1450 : ¬(Finite (sp13)) :=
  propLogic29 _ _ fact525 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1451 : ¬(Countable (sp13)) :=
  propLogic29 _ _ fact526 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1452 : FirstCountableTopology (sp13) :=
  propLogic34 _ _ fact527 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1453 : SecondCountableTopology (sp13) :=
  propLogic34 _ _ fact528 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1454 : BaireSpace (sp13) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1455 : T0Space (sp13) :=
  propLogic34 _ _ fact530 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1456 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic24 _ _ _ Shared03.fact113 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1457 : ¬(T1Space (sp24)) :=
  propLogic24 _ _ _ Shared03.fact754 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1458 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic24 _ _ _ Shared03.fact1094 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1459 : ¬(T2Space (sp24)) :=
  propLogic24 _ _ _ Shared03.fact1105 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1460 : TopologyByExample.DSpace (sp24) :=
  propLogic33 _ _ _ Shared03.fact740 fact474 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1461 : TopologyByExample.SoberSpace (sp51) :=
  propLogic40 _ _ _ Shared02.fact334 Shared03.fact53 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1462 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic3 _ _ fact1461 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact1463 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic33 _ _ _ Shared02.fact616 fact1462 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1464 : TopologyByExample.SoberSpace (sp24) :=
  propLogic33 _ _ _ Shared02.fact615 fact1461 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1465 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic24 _ _ _ Shared03.fact114 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1466 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h3200 : Nonempty TopologyByExample.KhalimskyLine := condition484
  have _h3201 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition485
  propLogic73 _ _ _ _ _ Shared03.fact66 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1467 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic28 _ _ _ fact1466 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1468 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h3206 : Nonempty TopologyByExample.KhalimskyLine := condition484
  have _h3207 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition485
  propLogic27 _ _ _ Shared03.fact50 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1469 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic28 _ _ _ fact1468 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1470 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h3212 : Nonempty TopologyByExample.KhalimskyLine := condition484
  have _h3213 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition485
  propLogic27 _ _ _ Shared03.fact49 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1471 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic28 _ _ _ fact1470 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1472 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic33 _ _ _ Shared03.fact149 fact482 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1473 : ¬(CompactSpace (sp24)) :=
  propLogic28 _ _ _ fact486 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1474 : LocallyCompactSpace (sp24) :=
  propLogic33 _ _ _ Shared03.fact148 fact488 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1475 : PrespectralSpace (sp24) :=
  propLogic33 _ _ _ Shared03.fact637 fact490 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1476 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic28 _ _ _ fact492 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1477 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic28 _ _ _ fact494 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1478 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic24 _ _ _ Shared03.fact1109 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1479 : ¬(Finite (sp24)) :=
  propLogic24 _ _ _ Shared03.fact176 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1480 : ¬(Countable (sp24)) :=
  propLogic28 _ _ _ fact498 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1481 : FirstCountableTopology (sp24) :=
  propLogic33 _ _ _ Shared03.fact744 fact500 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1482 : SecondCountableTopology (sp24) :=
  propLogic33 _ _ _ Shared03.fact743 fact502 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1483 : BaireSpace (sp51) :=
  have _h3240 : Nonempty TopologyByExample.KhalimskyLine := condition484
  have _h3241 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition485
  propLogic68 _ _ _ _ _ _ _ Shared03.fact1022 Shared03.fact52 Shared03.fact54 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1484 : BaireSpace (sp24) :=
  propLogic33 _ _ _ Shared01.fact389 fact1483 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1485 : T0Space (sp24) :=
  propLogic33 _ _ _ Shared03.fact112 fact505 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1486 : TopologyByExample.TDSpace (sp51) :=
  propLogic40 _ _ _ Shared02.fact337 Shared03.fact67 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1487 : ¬(T1Space (sp51)) :=
  have _h3249 : Nonempty TopologyByExample.KhalimskyLine := condition484
  have _h3250 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition485
  propLogic31 _ _ _ Shared03.fact1057 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1488 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h3253 : Nonempty TopologyByExample.KhalimskyLine := condition484
  have _h3254 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition485
  propLogic72 _ _ _ Shared03.fact64 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1489 : ¬(T2Space (sp51)) :=
  have _h3257 : Nonempty TopologyByExample.KhalimskyLine := condition484
  have _h3258 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition485
  propLogic27 _ _ _ Shared03.fact69 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1490 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h3261 : Nonempty TopologyByExample.KhalimskyLine := condition484
  have _h3262 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition485
  propLogic27 _ _ _ Shared03.fact48 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1491 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h3265 : Nonempty TopologyByExample.KhalimskyLine := condition484
  have _h3266 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition485
  propLogic27 _ _ _ Shared03.fact46 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1492 : ¬(Finite (sp51)) :=
  have _h3269 : Nonempty TopologyByExample.KhalimskyLine := condition484
  have _h3270 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition485
  propLogic27 _ _ _ Shared03.fact61 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1493 : TopologyByExample.TDSpace (sp58) :=
  propLogic55 _ _ _ Shared01.fact380 Shared02.fact399 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1494 : ¬(T1Space (sp58)) :=
  propLogic35 _ _ _ Shared02.fact400 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1495 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic35 _ _ _ Shared02.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1496 : ¬(T2Space (sp58)) :=
  propLogic35 _ _ _ Shared02.fact401 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1497 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic35 _ _ _ Shared03.fact1224 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1498 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic35 _ _ _ Shared03.fact1257 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1499 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic35 _ _ _ Shared03.fact1258 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1500 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic26 _ _ _ Shared01.fact353 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1501 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic26 _ _ _ Shared01.fact381 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1502 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic26 _ _ _ Shared01.fact359 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1503 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic26 _ _ _ Shared01.fact358 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1504 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic26 _ _ _ Shared01.fact370 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1505 : ¬(CompactSpace (sp58)) :=
  propLogic26 _ _ _ Shared01.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1506 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic26 _ _ _ Shared01.fact357 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1507 : ¬(PrespectralSpace (sp58)) :=
  propLogic26 _ _ _ Shared01.fact366 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1508 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic55 _ _ _ Shared01.fact362 Shared02.fact384 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1509 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic26 _ _ _ Shared01.fact379 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1510 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic26 _ _ _ Shared01.fact384 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1511 : ¬(Finite (sp58)) :=
  propLogic26 _ _ _ Shared01.fact376 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1512 : ¬(Countable (sp58)) :=
  propLogic26 _ _ _ Shared01.fact373 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1513 : FirstCountableTopology (sp58) :=
  propLogic55 _ _ _ Shared01.fact378 Shared03.fact1231 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1514 : SecondCountableTopology (sp58) :=
  propLogic55 _ _ _ Shared01.fact377 Shared03.fact1281 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1515 : BaireSpace (sp58) :=
  propLogic55 _ _ _ Shared01.fact360 Shared03.fact1215 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1516 : T0Space (sp58) :=
  propLogic55 _ _ _ Shared01.fact382 Shared03.fact1256 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1517 : TopologyByExample.TDSpace (sp30) :=
  propLogic34 _ _ fact1493 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1518 : Nonempty (sp58) := by
  have h3324 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1253
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3324
  have h3323 : Nonempty (sp58) := inferInstance
  exact h3323
private theorem fact1519 : ¬(T1Space (sp30)) :=
  have _h3325 : Nonempty (sp58) := condition1518
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact1520 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3328 : Nonempty (sp58) := condition1518
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact1521 : ¬(T2Space (sp30)) :=
  have _h3331 : Nonempty (sp58) := condition1518
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact1522 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic29 _ _ fact1497 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact1523 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic29 _ _ fact1498 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact1524 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic29 _ _ fact1499 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact1525 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic29 _ _ fact1500 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact1526 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic29 _ _ fact1501 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact1527 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic29 _ _ fact1502 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact1528 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic29 _ _ fact1503 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact1529 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic29 _ _ fact1504 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact1530 : CompactSpace (sp30) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact1531 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic29 _ _ fact1506 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact1532 : ¬(PrespectralSpace (sp30)) :=
  propLogic29 _ _ fact1507 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact1533 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic34 _ _ fact1508 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact1534 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic29 _ _ fact1509 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact1535 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3360 : Nonempty (sp58) := condition1518
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1536 : ¬(Finite (sp30)) :=
  propLogic29 _ _ fact1511 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact1537 : ¬(Countable (sp30)) :=
  propLogic29 _ _ fact1512 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact1538 : FirstCountableTopology (sp30) :=
  propLogic34 _ _ fact1513 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact1539 : SecondCountableTopology (sp30) :=
  propLogic34 _ _ fact1514 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact1540 : BaireSpace (sp30) :=
  propLogic34 _ _ fact1515 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact1541 : T0Space (sp30) :=
  propLogic34 _ _ fact1516 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact1542 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic29 _ _ fact598 («conditional_rule.closed-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1543 : Nonempty (sp15) := by
  have h3378 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  let : Nonempty TopologyByExample.NatTopScottSpace := h3378
  have h3377 : Nonempty (sp15) := inferInstance
  exact h3377
private theorem fact1544 : ¬(T1Space (sp2)) :=
  have _h3379 : Nonempty (sp15) := condition1543
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact1545 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h3382 : Nonempty (sp15) := condition1543
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact1546 : ¬(T2Space (sp2)) :=
  have _h3385 : Nonempty (sp15) := condition1543
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact1547 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic29 _ _ fact603 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1548 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic29 _ _ fact605 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1549 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic29 _ _ fact607 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1550 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic25 _ _ fact608 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1551 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic37 _ _ _ fact610 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1552 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic29 _ _ fact612 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1553 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic29 _ _ fact614 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1554 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic34 _ _ fact616 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1555 : ¬(CompactSpace (sp2)) :=
  propLogic29 _ _ fact618 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1556 : LocallyCompactSpace (sp2) :=
  propLogic34 _ _ fact620 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1557 : PrespectralSpace (sp2) :=
  propLogic34 _ _ fact622 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1558 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic34 _ _ fact624 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1559 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic29 _ _ fact626 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1560 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h3414 : Nonempty (sp15) := condition1543
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1561 : ¬(Finite (sp2)) :=
  propLogic29 _ _ fact628 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1562 : Countable (sp2) :=
  propLogic34 _ _ fact630 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1563 : FirstCountableTopology (sp2) :=
  propLogic34 _ _ fact632 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1564 : SecondCountableTopology (sp2) :=
  propLogic34 _ _ fact634 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1565 : BaireSpace (sp2) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1566 : T0Space (sp2) :=
  propLogic34 _ _ fact638 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1567 : TopologyByExample.TDSpace (sp19) :=
  propLogic34 _ _ fact639 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1568 : Nonempty (sp41) := by
  have h3432 : Nonempty TopologyByExample.KhalimskyLine := condition484
  let : Nonempty TopologyByExample.KhalimskyLine := h3432
  have h3431 : Nonempty (sp41) := inferInstance
  exact h3431
private theorem fact1569 : ¬(T1Space (sp19)) :=
  have _h3433 : Nonempty (sp41) := condition1568
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1570 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h3436 : Nonempty (sp41) := condition1568
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1571 : ¬(T2Space (sp19)) :=
  have _h3439 : Nonempty (sp41) := condition1568
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1572 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic29 _ _ fact602 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1573 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic29 _ _ fact604 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1574 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic29 _ _ fact606 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1575 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic25 _ _ fact643 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1576 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic37 _ _ _ fact609 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1577 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic29 _ _ fact611 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1578 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic29 _ _ fact613 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1579 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic34 _ _ fact615 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1580 : ¬(CompactSpace (sp19)) :=
  propLogic29 _ _ fact617 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1581 : LocallyCompactSpace (sp19) :=
  propLogic34 _ _ fact619 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1582 : PrespectralSpace (sp19) :=
  propLogic34 _ _ fact621 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1583 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic34 _ _ fact623 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1584 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic29 _ _ fact625 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1585 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h3468 : Nonempty (sp41) := condition1568
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1586 : ¬(Finite (sp19)) :=
  propLogic29 _ _ fact645 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1587 : Countable (sp19) :=
  propLogic34 _ _ fact629 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1588 : FirstCountableTopology (sp19) :=
  propLogic34 _ _ fact631 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1589 : SecondCountableTopology (sp19) :=
  propLogic34 _ _ fact633 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1590 : BaireSpace (sp19) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1591 : T0Space (sp19) :=
  propLogic34 _ _ fact637 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1592 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic29 _ _ fact646 («conditional_rule.closed-extension-t-d» (X := (sp39)))
private theorem fact1593 : ¬(T1Space (sp16)) :=
  have _h3485 : Nonempty (sp39) := condition725
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1594 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h3488 : Nonempty (sp39) := condition725
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1595 : ¬(T2Space (sp16)) :=
  have _h3491 : Nonempty (sp39) := condition725
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1596 : TopologyByExample.DSpace (sp16) :=
  propLogic34 _ _ fact650 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1597 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic29 _ _ fact651 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1598 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic29 _ _ fact652 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1599 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic25 _ _ fact653 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1600 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic37 _ _ _ fact654 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1601 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic29 _ _ fact655 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1602 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic29 _ _ fact656 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1603 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic34 _ _ fact657 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1604 : ¬(CompactSpace (sp16)) :=
  propLogic29 _ _ fact658 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1605 : LocallyCompactSpace (sp16) :=
  propLogic34 _ _ fact659 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1606 : PrespectralSpace (sp16) :=
  propLogic34 _ _ fact660 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1607 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic34 _ _ fact661 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1608 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic29 _ _ fact662 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1609 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h3520 : Nonempty (sp39) := condition725
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1610 : ¬(Finite (sp16)) :=
  propLogic29 _ _ fact664 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1611 : Countable (sp16) :=
  propLogic34 _ _ fact665 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1612 : FirstCountableTopology (sp16) :=
  propLogic34 _ _ fact666 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1613 : SecondCountableTopology (sp16) :=
  propLogic34 _ _ fact667 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1614 : BaireSpace (sp16) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1615 : T0Space (sp16) :=
  propLogic34 _ _ fact669 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1616 : TopologyByExample.TDSpace (sp42) :=
  propLogic34 _ _ fact670 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact1617 : ¬(T1Space (sp42)) :=
  have _h3537 : Nonempty (sp67) := condition750
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1618 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h3540 : Nonempty (sp67) := condition750
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1619 : ¬(T2Space (sp42)) :=
  have _h3543 : Nonempty (sp67) := condition750
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1620 : TopologyByExample.DSpace (sp42) :=
  propLogic34 _ _ fact674 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1621 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic29 _ _ fact675 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1622 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic29 _ _ fact676 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1623 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic25 _ _ fact677 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1624 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic37 _ _ _ fact678 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1625 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic29 _ _ fact679 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1626 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic29 _ _ fact680 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1627 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic34 _ _ fact681 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1628 : ¬(CompactSpace (sp42)) :=
  propLogic29 _ _ fact682 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1629 : LocallyCompactSpace (sp42) :=
  propLogic34 _ _ fact683 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1630 : PrespectralSpace (sp42) :=
  propLogic34 _ _ fact684 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1631 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic34 _ _ fact685 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1632 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic29 _ _ fact686 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1633 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h3572 : Nonempty (sp67) := condition750
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1634 : ¬(Finite (sp42)) :=
  propLogic29 _ _ fact688 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1635 : Countable (sp42) :=
  propLogic34 _ _ fact689 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1636 : FirstCountableTopology (sp42) :=
  propLogic34 _ _ fact690 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1637 : SecondCountableTopology (sp42) :=
  propLogic34 _ _ fact691 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1638 : BaireSpace (sp42) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1639 : T0Space (sp42) :=
  propLogic34 _ _ fact693 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1640 : TopologyByExample.DSpace (sp56) :=
  propLogic32 _ _ _ Shared03.fact740 Shared03.fact1047 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1641 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic32 _ _ _ Shared02.fact616 Shared02.fact341 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1642 : TopologyByExample.SoberSpace (sp56) :=
  propLogic32 _ _ _ Shared02.fact615 Shared02.fact334 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1643 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic32 _ _ _ Shared03.fact1097 Shared03.fact1048 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1644 : BaireSpace (sp56) :=
  propLogic32 _ _ _ Shared01.fact389 Shared03.fact1022 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1645 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic16 _ _ fact724 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1646 : ¬(T1Space (sp3)) :=
  propLogic2 _ _ fact1645 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1647 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic16 _ _ fact730 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1648 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic1 _ _ fact1647 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1649 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp18)))
private theorem fact1650 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp18)) :=
  have _h3609 : Nonempty (sp39) := condition725
  propLogic20 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp39)))
private theorem fact1651 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic15 _ _ fact1650 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp18)))
private theorem fact1652 : ¬(T2Space (sp3)) :=
  propLogic23 _ _ _ fact1649 fact1651 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1653 : TopologyByExample.DSpace (sp3) :=
  propLogic19 _ _ fact729 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1654 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic16 _ _ fact731 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1655 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic15 _ _ fact732 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1656 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic98 _ _ _ fact733 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1657 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic16 _ _ fact734 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1658 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic16 _ _ fact735 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1659 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic19 _ _ fact736 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1660 : CompactSpace (sp3) :=
  propLogic19 _ _ fact737 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1661 : LocallyCompactSpace (sp3) :=
  propLogic19 _ _ fact738 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1662 : PrespectralSpace (sp3) :=
  propLogic19 _ _ fact739 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1663 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic19 _ _ fact740 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1664 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic16 _ _ fact741 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1665 : PreconnectedSpace (sp3) :=
  propLogic0 _ _ fact1649 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact1666 : ¬(IndiscreteTopology (sp3)) :=
  propLogic1 _ _ fact1664 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact1667 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic46 _ _ _ fact1665 fact1666 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact1668 : ¬(Finite (sp3)) :=
  propLogic16 _ _ fact743 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1669 : Countable (sp3) :=
  propLogic19 _ _ fact744 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1670 : FirstCountableTopology (sp3) :=
  propLogic19 _ _ fact745 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1671 : SecondCountableTopology (sp3) :=
  propLogic19 _ _ fact746 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1672 : BaireSpace (sp3) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1673 : T0Space (sp3) :=
  propLogic19 _ _ fact748 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1674 : TopologyByExample.TDSpace (sp22) :=
  propLogic19 _ _ fact749 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1675 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp45)))
private theorem fact1676 : PreconnectedSpace (sp22) :=
  propLogic0 _ _ fact1675 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1677 : TopologyByExample.HasIsolatedPoint (sp22) :=
  propLogic12 _ («conditional_rule.closed-extension-isolated-point» (X := (sp45)))
private theorem fact1678 : PreconnectedSpace (sp45) :=
  propLogic12 _ («conditional_rule.open-extension-connected» (X := (sp67)))
private theorem fact1679 : ¬(TotallyDisconnectedSpace (sp67)) :=
  propLogic27 _ _ _ Shared01.fact292 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1680 : ¬(TopologyByExample.HasDispersionPoint (sp45)) :=
  propLogic114 _ _ fact1679 («conditional_rule.open-extension-dispersion-point» (X := (sp67)))
private theorem fact1681 : ¬(CompletelyNormalSpace (sp67)) :=
  propLogic27 _ _ _ Shared01.fact277 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1682 : ¬(CompletelyNormalSpace (sp45)) :=
  propLogic29 _ _ fact1681 («conditional_rule.open-extension-completely-normal» (X := (sp67)))
private theorem fact1683 : ¬(TopologyByExample.BiconnectedSpace (sp45)) :=
  propLogic116 _ _ _ _ fact751 fact1680 fact1682 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp45)) (h1 := h1) (h3 := h3))
private theorem fact1684 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic117 _ _ _ fact1678 fact1683 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp45)))
private theorem fact1685 : ¬(Subsingleton (sp22)) :=
  propLogic2 _ _ fact1684 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp22)))
private theorem fact1686 : ¬(T1Space (sp22)) :=
  propLogic58 _ _ _ _ fact1676 fact1677 fact1685 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp22)))
private theorem fact1687 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic16 _ _ fact755 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1688 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic1 _ _ fact1687 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1689 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp45)) :=
  have _h3688 : Nonempty (sp67) := condition750
  propLogic20 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp67)))
private theorem fact1690 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic15 _ _ fact1689 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp45)))
private theorem fact1691 : ¬(T2Space (sp22)) :=
  propLogic23 _ _ _ fact1675 fact1690 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1692 : TopologyByExample.DSpace (sp22) :=
  propLogic19 _ _ fact754 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1693 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic16 _ _ fact756 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1694 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic15 _ _ fact757 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1695 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic98 _ _ _ fact758 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1696 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic16 _ _ fact759 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1697 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic16 _ _ fact760 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1698 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic19 _ _ fact761 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1699 : CompactSpace (sp22) :=
  propLogic19 _ _ fact762 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1700 : LocallyCompactSpace (sp22) :=
  propLogic19 _ _ fact763 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1701 : PrespectralSpace (sp22) :=
  propLogic19 _ _ fact764 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1702 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic19 _ _ fact765 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1703 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic16 _ _ fact766 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1704 : ¬(IndiscreteTopology (sp22)) :=
  propLogic1 _ _ fact1703 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1705 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic46 _ _ _ fact1676 fact1704 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1706 : ¬(Finite (sp22)) :=
  propLogic16 _ _ fact768 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1707 : Countable (sp22) :=
  propLogic19 _ _ fact769 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1708 : FirstCountableTopology (sp22) :=
  propLogic19 _ _ fact770 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1709 : SecondCountableTopology (sp22) :=
  propLogic19 _ _ fact771 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1710 : BaireSpace (sp22) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1711 : T0Space (sp22) :=
  propLogic19 _ _ fact773 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1712 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic29 _ _ Shared02.fact1073 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1713 : Nonempty (sp56) := by
  have h3736 : Nonempty TopologyByExample.NatTopScottSpace := condition775
  let : Nonempty TopologyByExample.NatTopScottSpace := h3736
  have h3735 : Nonempty (sp56) := inferInstance
  exact h3735
private theorem fact1714 : ¬(T1Space (sp29)) :=
  have _h3737 : Nonempty (sp56) := condition1713
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact1715 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3740 : Nonempty (sp56) := condition1713
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact1716 : ¬(T2Space (sp29)) :=
  have _h3743 : Nonempty (sp56) := condition1713
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact1717 : TopologyByExample.DSpace (sp29) :=
  propLogic34 _ _ fact1640 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact1718 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic34 _ _ fact1641 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact1719 : TopologyByExample.SoberSpace (sp29) :=
  propLogic34 _ _ fact1642 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact1720 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic29 _ _ Shared02.fact1058 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact1721 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic34 _ _ fact1643 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact1722 : TopologyByExample.BSpace (sp29) :=
  propLogic34 _ _ Shared02.fact1059 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact1723 : TopologyByExample.CSpace (sp29) :=
  propLogic34 _ _ Shared02.fact1060 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact1724 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic34 _ _ Shared02.fact1065 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact1725 : CompactSpace (sp29) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact1726 : LocallyCompactSpace (sp29) :=
  propLogic34 _ _ Shared02.fact1070 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact1727 : PrespectralSpace (sp29) :=
  propLogic34 _ _ Shared02.fact1064 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact1728 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic34 _ _ Shared02.fact1062 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact1729 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic29 _ _ Shared02.fact1071 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact1730 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h3772 : Nonempty (sp56) := condition1713
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1731 : ¬(Finite (sp29)) :=
  propLogic29 _ _ Shared02.fact1067 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact1732 : Countable (sp29) :=
  propLogic34 _ _ Shared02.fact1066 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact1733 : FirstCountableTopology (sp29) :=
  propLogic34 _ _ Shared02.fact1068 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact1734 : SecondCountableTopology (sp29) :=
  propLogic34 _ _ Shared02.fact1072 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact1735 : BaireSpace (sp29) :=
  propLogic34 _ _ fact1644 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact1736 : T0Space (sp29) :=
  propLogic34 _ _ Shared02.fact1074 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact1737 : TopologyByExample.TDSpace (sp62) :=
  propLogic34 _ _ Shared02.fact337 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1738 : ¬(T1Space (sp62)) :=
  have _h3789 : Nonempty TopologyByExample.KhalimskyLine := condition484
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1739 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3792 : Nonempty TopologyByExample.KhalimskyLine := condition484
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1740 : ¬(T2Space (sp62)) :=
  have _h3795 : Nonempty TopologyByExample.KhalimskyLine := condition484
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1741 : TopologyByExample.DSpace (sp62) :=
  propLogic34 _ _ Shared03.fact1047 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1742 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic34 _ _ Shared02.fact341 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1743 : TopologyByExample.SoberSpace (sp62) :=
  propLogic34 _ _ Shared02.fact334 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1744 : AlexandrovDiscrete (sp62) :=
  propLogic34 _ _ Shared03.fact150 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1745 : TopologyByExample.ScottTopologySpace (sp62) :=
  propLogic34 _ _ Shared03.fact1048 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1746 : TopologyByExample.BSpace (sp62) :=
  propLogic34 _ _ Shared03.fact1027 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1747 : TopologyByExample.CSpace (sp62) :=
  propLogic34 _ _ Shared03.fact1046 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1748 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic34 _ _ Shared03.fact152 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1749 : CompactSpace (sp62) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1750 : LocallyCompactSpace (sp62) :=
  propLogic34 _ _ Shared03.fact151 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1751 : PrespectralSpace (sp62) :=
  propLogic34 _ _ Shared03.fact1028 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1752 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic34 _ _ Shared03.fact132 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1753 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic29 _ _ Shared03.fact191 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1754 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3824 : Nonempty TopologyByExample.KhalimskyLine := condition484
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1755 : ¬(Finite (sp62)) :=
  propLogic29 _ _ Shared03.fact1034 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1756 : Countable (sp62) :=
  propLogic34 _ _ Shared03.fact164 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1757 : FirstCountableTopology (sp62) :=
  propLogic34 _ _ Shared03.fact1036 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1758 : SecondCountableTopology (sp62) :=
  propLogic34 _ _ Shared03.fact1050 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1759 : BaireSpace (sp62) :=
  propLogic34 _ _ Shared03.fact1022 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1760 : T0Space (sp62) :=
  propLogic34 _ _ Shared03.fact214 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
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
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared02.fact1236, Shared02.fact1241, fact109, fact111, Shared02.fact1234, fact113, fact115, fact117, fact119, fact121, fact123, Shared02.fact1226, fact125, fact127, fact129, fact131, fact133, fact135, fact137, fact139, fact141, fact143, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false Shared02.fact1236) (dec_false Shared02.fact1241) (dec_false fact109) (dec_false fact111) (dec_true Shared02.fact1234) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_false fact123) (dec_true Shared02.fact1226) (dec_false fact125) (dec_true fact127) (dec_false fact129) (dec_false fact131) (dec_false fact133) (dec_false fact135) (dec_false fact137) (dec_false fact139) (dec_false fact141) (dec_false fact143) (dec_false fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared02.fact1239, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact146, fact147, fact108, fact110, Shared02.fact1233, fact112, fact114, fact116, fact118, fact120, fact122, Shared02.fact1225, fact124, fact126, fact128, fact130, fact132, fact134, fact136, fact138, fact140, fact142, fact144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact146) (dec_true fact147) (dec_false fact108) (dec_false fact110) (dec_true Shared02.fact1233) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_false fact122) (dec_true Shared02.fact1225) (dec_false fact124) (dec_true fact126) (dec_false fact128) (dec_false fact130) (dec_false fact132) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_false fact140) (dec_false fact142) (dec_false fact144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared02.fact1238, realises31⟩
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
-- 10001000000101000000100: sum(long-ray, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  Core.mk_realises 1058833 (dec_true fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_true fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact213, realises230⟩
-- 11001000000101000000100: sum(long-ray, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  Core.mk_realises 1058835 (dec_true fact214) (dec_true fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_false fact235) (dec_false fact236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact237, realises231⟩
-- 00000000000101010000100: sum(long-ray, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness279 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises279 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  Core.mk_realises 1091584 (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_true fact251) (dec_false fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_false fact259) (dec_false fact260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow279 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact261, realises279⟩
-- 00001000000101010000100: sum(long-ray, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises281 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  Core.mk_realises 1091600 (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_true fact273) (dec_false fact274) (dec_true fact275) (dec_false fact276) (dec_true fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact285, realises281⟩
-- 10001000000101010000100: sum(long-ray, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness282 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises282 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  Core.mk_realises 1091601 (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_false fact298) (dec_true fact299) (dec_false fact300) (dec_true fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact309, realises282⟩
-- 11001000000101010000100: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness283 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises283 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  Core.mk_realises 1091603 (dec_true fact310) (dec_true fact311) (dec_false fact312) (dec_false fact313) (dec_true fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_false fact322) (dec_true fact323) (dec_false fact324) (dec_true fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_false fact331) (dec_false fact332)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, fact333, realises283⟩
-- 00000000000111010000100: open-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness287 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact334, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises287 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  Core.mk_realises 1095680 (dec_false fact334) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_true fact347) (dec_true fact348) (dec_true fact349) (dec_false fact350) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_true fact356) (dec_false fact357) (dec_false fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact359, realises287⟩
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact360, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact360) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_true fact372) (dec_true fact373) (dec_true fact374) (dec_false fact375) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_true fact381) (dec_false fact382) (dec_false fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact384, realises290⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact30, fact34, fact36, fact38, fact40, fact42, fact44, fact385, fact386, fact387, fact388, fact70, fact72, fact74, fact389, fact77, fact390, fact391, fact392, fact393, fact395, fact397, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true fact30) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact42) (dec_false fact44) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_true fact70) (dec_false fact72) (dec_true fact74) (dec_false fact389) (dec_false fact77) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_true fact395) (dec_true fact397) (dec_false fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, fact105, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_true fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_true fact418) (dec_true fact419) (dec_false fact420)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact421, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact422, fact423, fact424, fact425, fact427, fact429, fact431, fact432, fact434, fact436, fact438, fact440, fact442, fact444, fact446, fact448, fact450, fact451, fact452, fact454, fact456, fact458, fact460⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact427) (dec_false fact429) (dec_false fact431) (dec_false fact432) (dec_false fact434) (dec_false fact436) (dec_false fact438) (dec_true fact440) (dec_false fact442) (dec_true fact444) (dec_true fact446) (dec_false fact448) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact454) (dec_true fact456) (dec_true fact458) (dec_false fact460)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact462, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact463, fact464, fact465, fact466, fact426, fact428, fact430, fact467, fact433, fact435, fact437, fact439, fact441, fact443, fact445, fact447, fact449, fact468, fact469, fact453, fact455, fact457, fact459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact426) (dec_false fact428) (dec_false fact430) (dec_false fact467) (dec_false fact433) (dec_false fact435) (dec_false fact437) (dec_true fact439) (dec_false fact441) (dec_true fact443) (dec_true fact445) (dec_false fact447) (dec_false fact449) (dec_false fact468) (dec_false fact469) (dec_false fact453) (dec_true fact455) (dec_true fact457) (dec_false fact459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact461, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact470, fact471, fact472, fact473, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact483, fact487, fact489, fact491, fact493, fact495, fact496, fact497, fact499, fact501, fact503, fact504⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_true fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_true fact483) (dec_false fact487) (dec_true fact489) (dec_true fact491) (dec_false fact493) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact499) (dec_true fact501) (dec_true fact503) (dec_false fact504)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact506, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_true fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_true fact518) (dec_false fact519) (dec_true fact520) (dec_true fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_true fact527) (dec_true fact528) (dec_false fact529)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact530, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_true fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_true fact551) (dec_true fact552) (dec_false fact553)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact554, realises372⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact555, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact555) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_true fact568) (dec_false fact569) (dec_false fact570) (dec_true fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_true fact576) (dec_true fact577) (dec_false fact578)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact579, realises381⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact150, fact149, fact153, fact148, fact156, fact158, fact160, fact583, fact584, fact588, fact587, fact589, fact592, fact586, fact593, fact170, fact594, fact176, fact596, fact179, fact590, fact597, fact186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact150) (dec_true fact149) (dec_true fact153) (dec_true fact148) (dec_true fact156) (dec_true fact158) (dec_true fact160) (dec_false fact583) (dec_false fact584) (dec_false fact588) (dec_false fact587) (dec_false fact589) (dec_false fact592) (dec_false fact586) (dec_false fact593) (dec_true fact170) (dec_false fact594) (dec_false fact176) (dec_false fact596) (dec_true fact179) (dec_true fact590) (dec_true fact597) (dec_false fact186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact188, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact598, fact599, fact600, fact601, fact603, fact605, fact607, fact608, fact610, fact612, fact614, fact616, fact618, fact620, fact622, fact624, fact626, fact627, fact628, fact630, fact632, fact634, fact636⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact603) (dec_false fact605) (dec_false fact607) (dec_false fact608) (dec_false fact610) (dec_false fact612) (dec_false fact614) (dec_true fact616) (dec_false fact618) (dec_true fact620) (dec_true fact622) (dec_true fact624) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_true fact630) (dec_true fact632) (dec_true fact634) (dec_false fact636)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact638, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact639, fact640, fact641, fact642, fact602, fact604, fact606, fact643, fact609, fact611, fact613, fact615, fact617, fact619, fact621, fact623, fact625, fact644, fact645, fact629, fact631, fact633, fact635⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact602) (dec_false fact604) (dec_false fact606) (dec_false fact643) (dec_false fact609) (dec_false fact611) (dec_false fact613) (dec_true fact615) (dec_false fact617) (dec_true fact619) (dec_true fact621) (dec_true fact623) (dec_false fact625) (dec_false fact644) (dec_false fact645) (dec_true fact629) (dec_true fact631) (dec_true fact633) (dec_false fact635)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact637, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_true fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true fact657) (dec_false fact658) (dec_true fact659) (dec_true fact660) (dec_true fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_true fact665) (dec_true fact666) (dec_true fact667) (dec_false fact668)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact669, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_true fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_true fact681) (dec_false fact682) (dec_true fact683) (dec_true fact684) (dec_true fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_true fact689) (dec_true fact690) (dec_true fact691) (dec_false fact692)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact693, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact704, fact706, fact707, fact708, fact709, fact710, fact712, fact713, fact714, fact715, fact717, fact718, fact719, fact720⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_true fact702) (dec_true fact704) (dec_true fact706) (dec_true fact707) (dec_false fact708) (dec_true fact709) (dec_true fact710) (dec_true fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_true fact717) (dec_true fact718) (dec_true fact719) (dec_false fact720)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact721, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact722, Shared01.fact1105, Shared01.fact1084, Shared01.fact1110, Shared01.fact1073, Shared01.fact1111, Shared01.fact1097, fact723, Shared01.fact1092, fact703, fact705, Shared01.fact1072, Shared01.fact1064, Shared01.fact1085, Shared01.fact1069, fact711, Shared01.fact1087, Shared01.fact1112, Shared01.fact1075, fact716, Shared01.fact1078, Shared01.fact1096, Shared01.fact1060⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact722) (dec_false Shared01.fact1105) (dec_false Shared01.fact1084) (dec_false Shared01.fact1110) (dec_false Shared01.fact1073) (dec_false Shared01.fact1111) (dec_false Shared01.fact1097) (dec_true fact723) (dec_true Shared01.fact1092) (dec_true fact703) (dec_true fact705) (dec_true Shared01.fact1072) (dec_false Shared01.fact1064) (dec_true Shared01.fact1085) (dec_true Shared01.fact1069) (dec_true fact711) (dec_false Shared01.fact1087) (dec_false Shared01.fact1112) (dec_false Shared01.fact1075) (dec_true fact716) (dec_true Shared01.fact1078) (dec_true Shared01.fact1096) (dec_false Shared01.fact1060)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact1100, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact724, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact724) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_true fact736) (dec_true fact737) (dec_true fact738) (dec_true fact739) (dec_true fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_true fact744) (dec_true fact745) (dec_true fact746) (dec_false fact747)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact748, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact749, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact749) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_true fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_true fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_true fact769) (dec_true fact770) (dec_true fact771) (dec_false fact772)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact773, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact774, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact774) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_true fact784) (dec_true fact785) (dec_true fact786) (dec_true fact787) (dec_true fact788) (dec_true fact789) (dec_true fact790) (dec_true fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_true fact795) (dec_true fact796) (dec_true fact797) (dec_false fact798)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact799, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact800, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact800) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_true fact808) (dec_true fact809) (dec_true fact810) (dec_true fact811) (dec_true fact812) (dec_true fact813) (dec_true fact814) (dec_true fact815) (dec_true fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820) (dec_true fact821) (dec_true fact822) (dec_false fact823)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact824, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact825, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact825) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_true fact838) (dec_false fact839) (dec_true fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact850, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact851, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false fact851) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_true fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864) (dec_false fact865) (dec_true fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_true fact875)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact876, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact877, fact878, fact879, fact880, fact881, fact883, fact882, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_true fact881) (dec_true fact883) (dec_true fact882) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_true fact888) (dec_false fact889) (dec_true fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_true fact899)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact900, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact901, fact903, fact904, fact905, fact907, fact910, fact909, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact929⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact901) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact907) (dec_true fact910) (dec_true fact909) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_true fact915) (dec_true fact916) (dec_true fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_true fact929)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact930, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact931, fact932, fact933, fact934, fact935, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_true fact935) (dec_true fact937) (dec_true fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_true fact943) (dec_true fact944) (dec_true fact945) (dec_false fact946) (dec_true fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_true fact955)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact956, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨fact29, fact28, fact52, fact957, fact906, fact936, fact908, fact47, fact49, fact60, fact62, fact69, fact66, fact68, fact59, fact947, fact82, fact58, fact86, fact91, fact96, fact99, fact928⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true fact29) (dec_true fact28) (dec_true fact52) (dec_true fact957) (dec_true fact906) (dec_true fact936) (dec_true fact908) (dec_false fact47) (dec_false fact49) (dec_false fact60) (dec_false fact62) (dec_true fact69) (dec_true fact66) (dec_true fact68) (dec_false fact59) (dec_true fact947) (dec_false fact82) (dec_false fact58) (dec_false fact86) (dec_false fact91) (dec_false fact96) (dec_false fact99) (dec_true fact928)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact104, realises629⟩
-- 00000000000101000000101: closed-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness756 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact958, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises756 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  Core.mk_realises 5253120 (dec_false fact958) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_true fact970) (dec_false fact971) (dec_true fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_true fact979) (dec_false fact980) (dec_true fact981)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow756 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact982, realises756⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact983, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact983) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_true fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_true fact995) (dec_false fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_true fact1004) (dec_false fact1005) (dec_true fact1006)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1007, realises759⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1008, fact1009, fact1010, fact1011, fact1012, fact1014, fact1013, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_true fact1012) (dec_true fact1014) (dec_true fact1013) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_false fact1020) (dec_true fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1028) (dec_false fact1029) (dec_true fact1030)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1031, realises761⟩
-- 00000000000111000000101: closed-extension(open-extension(sum(long-ray, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness768 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1032, fact1034, fact1036, fact1040, fact1033, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1035, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises768 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  Core.mk_realises 5257216 (dec_false fact1032) (dec_false fact1034) (dec_false fact1036) (dec_false fact1040) (dec_false fact1033) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_true fact1047) (dec_true fact1048) (dec_true fact1049) (dec_false fact1050) (dec_false fact1035) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055) (dec_false fact1056) (dec_true fact1057)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow768 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1058, realises768⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_true fact1070) (dec_false fact1071) (dec_true fact1072) (dec_false fact1073) (dec_true fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_true fact1079) (dec_false fact1080) (dec_true fact1081)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1082, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1083, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact1083) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_true fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_true fact1095) (dec_false fact1096) (dec_true fact1097) (dec_false fact1098) (dec_true fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_true fact1104) (dec_false fact1105) (dec_true fact1106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1107, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_true fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_true fact1119) (dec_false fact1120) (dec_true fact1121) (dec_false fact1122) (dec_true fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_true fact1128) (dec_false fact1129) (dec_true fact1130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1131, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_true fact1136) (dec_true fact1137) (dec_true fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_true fact1143) (dec_false fact1144) (dec_true fact1145) (dec_false fact1146) (dec_true fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_true fact1152) (dec_false fact1153) (dec_true fact1154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1155, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_true fact1160) (dec_true fact1161) (dec_true fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167) (dec_false fact1168) (dec_true fact1169) (dec_false fact1170) (dec_true fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_false fact1177) (dec_true fact1178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1179, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared02.fact361, Shared02.fact344, Shared02.fact349, Shared02.fact343, Shared02.fact370, Shared02.fact378, Shared02.fact376, Shared02.fact348, Shared02.fact374, Shared02.fact355, Shared02.fact362, Shared02.fact366, Shared02.fact364, Shared02.fact365, Shared02.fact354, Shared02.fact363, Shared02.fact373, Shared02.fact353, Shared02.fact371, Shared02.fact369, Shared02.fact372, Shared02.fact375, Shared02.fact360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared02.fact361) (dec_true Shared02.fact344) (dec_true Shared02.fact349) (dec_true Shared02.fact343) (dec_true Shared02.fact370) (dec_true Shared02.fact378) (dec_true Shared02.fact376) (dec_false Shared02.fact348) (dec_false Shared02.fact374) (dec_false Shared02.fact355) (dec_false Shared02.fact362) (dec_true Shared02.fact366) (dec_false Shared02.fact364) (dec_true Shared02.fact365) (dec_false Shared02.fact354) (dec_true Shared02.fact363) (dec_false Shared02.fact373) (dec_false Shared02.fact353) (dec_false Shared02.fact371) (dec_false Shared02.fact369) (dec_true Shared02.fact372) (dec_false Shared02.fact375) (dec_true Shared02.fact360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared02.fact377, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_true fact1184) (dec_true fact1185) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1191) (dec_true fact1192) (dec_true fact1193) (dec_false fact1194) (dec_true fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200) (dec_false fact1201) (dec_true fact1202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1203, realises842⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1224) (dec_true fact1225) (dec_true fact1226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1227, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_true fact1233) (dec_true fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_true fact1248) (dec_true fact1249) (dec_true fact1250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1251, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1252, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1252) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_true fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_true fact1275) (dec_true fact1276) (dec_true fact1277)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1278, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1279, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1279) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_true fact1287) (dec_true fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_true fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_true fact1302) (dec_true fact1303) (dec_true fact1304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1305, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1306, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1306) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_true fact1318) (dec_false fact1319) (dec_true fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_true fact1327) (dec_true fact1328) (dec_true fact1329)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1330, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1331, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1331) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_true fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact1343) (dec_false fact1344) (dec_true fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352) (dec_true fact1353) (dec_true fact1354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1355, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1356, fact1357, fact1358, fact1359, fact1360, fact1362, fact1361, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_true fact1360) (dec_true fact1362) (dec_true fact1361) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_true fact1367) (dec_false fact1368) (dec_true fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_true fact1376) (dec_true fact1377) (dec_true fact1378)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1379, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_true fact1385) (dec_true fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_true fact1391) (dec_false fact1392) (dec_true fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_true fact1400) (dec_true fact1401) (dec_true fact1402)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1403, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared00.fact342, Shared02.fact1231, Shared00.fact357, Shared00.fact361, Shared02.fact1232, fact5, Shared00.fact359, Shared00.fact338, Shared00.fact358, Shared00.fact337, Shared00.fact343, Shared02.fact1224, Shared00.fact347, Shared02.fact1223, Shared00.fact336, Shared00.fact344, Shared00.fact355, Shared00.fact362, Shared00.fact356, Shared00.fact353, fact394, fact396, Shared00.fact340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared00.fact342) (dec_true Shared02.fact1231) (dec_false Shared00.fact357) (dec_false Shared00.fact361) (dec_true Shared02.fact1232) (dec_true fact5) (dec_true Shared00.fact359) (dec_false Shared00.fact338) (dec_false Shared00.fact358) (dec_false Shared00.fact337) (dec_false Shared00.fact343) (dec_true Shared02.fact1224) (dec_false Shared00.fact347) (dec_true Shared02.fact1223) (dec_false Shared00.fact336) (dec_false Shared00.fact344) (dec_false Shared00.fact355) (dec_false Shared00.fact362) (dec_false Shared00.fact356) (dec_false Shared00.fact353) (dec_true fact394) (dec_true fact396) (dec_true Shared00.fact340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared02.fact1237, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1404, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1404) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_true fact1418) (dec_false fact1419) (dec_true fact1420) (dec_true fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_true fact1427) (dec_true fact1428) (dec_true fact1429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1430, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1431, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1431) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_true fact1443) (dec_false fact1444) (dec_true fact1445) (dec_true fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_true fact1452) (dec_true fact1453) (dec_true fact1454)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1455, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1456, fact1457, fact1458, fact1459, fact1460, fact1463, fact1464, fact1465, fact1467, fact1469, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_true fact1460) (dec_true fact1463) (dec_true fact1464) (dec_false fact1465) (dec_false fact1467) (dec_false fact1469) (dec_false fact1471) (dec_true fact1472) (dec_false fact1473) (dec_true fact1474) (dec_true fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_true fact1482) (dec_true fact1484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1485, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1486, fact1487, fact1488, fact1489, fact474, fact1462, fact1461, fact1490, fact1466, fact1468, fact1470, fact482, fact486, fact488, fact490, fact492, fact494, fact1491, fact1492, fact498, fact500, fact502, fact1483⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_true fact474) (dec_true fact1462) (dec_true fact1461) (dec_false fact1490) (dec_false fact1466) (dec_false fact1468) (dec_false fact1470) (dec_true fact482) (dec_false fact486) (dec_true fact488) (dec_true fact490) (dec_false fact492) (dec_false fact494) (dec_false fact1491) (dec_false fact1492) (dec_false fact498) (dec_true fact500) (dec_true fact502) (dec_true fact1483)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact505, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_true fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_true fact1513) (dec_true fact1514) (dec_true fact1515)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1516, realises952⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1517, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1517) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_true fact1530) (dec_false fact1531) (dec_false fact1532) (dec_true fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1541, realises960⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1542, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1542) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_true fact1554) (dec_false fact1555) (dec_true fact1556) (dec_true fact1557) (dec_true fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1566, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1567, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1567) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_false fact1580) (dec_true fact1581) (dec_true fact1582) (dec_true fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1591, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_true fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_true fact1603) (dec_false fact1604) (dec_true fact1605) (dec_true fact1606) (dec_true fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_true fact1611) (dec_true fact1612) (dec_true fact1613) (dec_true fact1614)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1615, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_true fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_true fact1627) (dec_false fact1628) (dec_true fact1629) (dec_true fact1630) (dec_true fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_true fact1635) (dec_true fact1636) (dec_true fact1637) (dec_true fact1638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1639, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared02.fact1073, Shared02.fact1075, Shared02.fact1069, Shared02.fact1076, fact1640, fact1641, fact1642, Shared02.fact1058, fact1643, Shared02.fact1059, Shared02.fact1060, Shared02.fact1065, Shared02.fact1063, Shared02.fact1070, Shared02.fact1064, Shared02.fact1062, Shared02.fact1071, Shared02.fact1077, Shared02.fact1067, Shared02.fact1066, Shared02.fact1068, Shared02.fact1072, fact1644⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared02.fact1073) (dec_false Shared02.fact1075) (dec_false Shared02.fact1069) (dec_false Shared02.fact1076) (dec_true fact1640) (dec_true fact1641) (dec_true fact1642) (dec_false Shared02.fact1058) (dec_true fact1643) (dec_true Shared02.fact1059) (dec_true Shared02.fact1060) (dec_true Shared02.fact1065) (dec_false Shared02.fact1063) (dec_true Shared02.fact1070) (dec_true Shared02.fact1064) (dec_true Shared02.fact1062) (dec_false Shared02.fact1071) (dec_false Shared02.fact1077) (dec_false Shared02.fact1067) (dec_true Shared02.fact1066) (dec_true Shared02.fact1068) (dec_true Shared02.fact1072) (dec_true fact1644)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared02.fact1074, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared02.fact337, Shared03.fact1057, Shared03.fact1042, Shared03.fact1062, Shared03.fact1047, Shared02.fact341, Shared02.fact334, Shared03.fact150, Shared03.fact1048, Shared03.fact1027, Shared03.fact1046, Shared03.fact152, Shared03.fact142, Shared03.fact151, Shared03.fact1028, Shared03.fact132, Shared03.fact191, Shared03.fact1041, Shared03.fact1034, Shared03.fact164, Shared03.fact1036, Shared03.fact1050, Shared03.fact1022⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared02.fact337) (dec_false Shared03.fact1057) (dec_false Shared03.fact1042) (dec_false Shared03.fact1062) (dec_true Shared03.fact1047) (dec_true Shared02.fact341) (dec_true Shared02.fact334) (dec_true Shared03.fact150) (dec_true Shared03.fact1048) (dec_true Shared03.fact1027) (dec_true Shared03.fact1046) (dec_true Shared03.fact152) (dec_false Shared03.fact142) (dec_true Shared03.fact151) (dec_true Shared03.fact1028) (dec_true Shared03.fact132) (dec_false Shared03.fact191) (dec_false Shared03.fact1041) (dec_false Shared03.fact1034) (dec_true Shared03.fact164) (dec_true Shared03.fact1036) (dec_true Shared03.fact1050) (dec_true Shared03.fact1022)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact214, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1645, fact1646, fact1648, fact1652, fact1653, fact1647, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1645) (dec_false fact1646) (dec_false fact1648) (dec_false fact1652) (dec_true fact1653) (dec_false fact1647) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_true fact1659) (dec_true fact1660) (dec_true fact1661) (dec_true fact1662) (dec_true fact1663) (dec_false fact1664) (dec_false fact1667) (dec_false fact1668) (dec_true fact1669) (dec_true fact1670) (dec_true fact1671) (dec_true fact1672)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1673, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1674, fact1686, fact1688, fact1691, fact1692, fact1687, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1674) (dec_false fact1686) (dec_false fact1688) (dec_false fact1691) (dec_true fact1692) (dec_false fact1687) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_true fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701) (dec_true fact1702) (dec_false fact1703) (dec_false fact1705) (dec_false fact1706) (dec_true fact1707) (dec_true fact1708) (dec_true fact1709) (dec_true fact1710)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1711, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1712, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1712) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_true fact1717) (dec_true fact1718) (dec_true fact1719) (dec_false fact1720) (dec_true fact1721) (dec_true fact1722) (dec_true fact1723) (dec_true fact1724) (dec_true fact1725) (dec_true fact1726) (dec_true fact1727) (dec_true fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_true fact1732) (dec_true fact1733) (dec_true fact1734) (dec_true fact1735)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1736, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1737) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_true fact1741) (dec_true fact1742) (dec_true fact1743) (dec_true fact1744) (dec_true fact1745) (dec_true fact1746) (dec_true fact1747) (dec_true fact1748) (dec_true fact1749) (dec_true fact1750) (dec_true fact1751) (dec_true fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_true fact1756) (dec_true fact1757) (dec_true fact1758) (dec_true fact1759)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1760, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
