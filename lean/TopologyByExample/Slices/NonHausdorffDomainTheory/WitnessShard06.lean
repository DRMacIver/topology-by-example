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
private noncomputable abbrev sp25 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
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
  propLogic64 _ _ _ Shared01.fact243 Shared00.fact410 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp12)) :=
  propLogic21 _ _ _ Shared00.fact412 («conditional_rule.sum-t1» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic14 _ _ _ Shared01.fact258 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp12)) :=
  propLogic14 _ _ _ Shared01.fact262 («conditional_rule.sum-t2» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp12) :=
  propLogic64 _ _ _ Shared01.fact255 Shared00.fact403 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic3 _ _ Shared01.fact260 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp68)))
private theorem fact6 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic64 _ _ _ fact5 Shared00.fact413 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic21 _ _ _ Shared00.fact409 («conditional_rule.sum-sober» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic14 _ _ _ Shared01.fact239 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic14 _ _ _ Shared01.fact259 («conditional_rule.sum-scott» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic14 _ _ _ Shared01.fact238 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic14 _ _ _ Shared01.fact244 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic21 _ _ _ Shared00.fact401 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(CompactSpace (sp12)) :=
  propLogic14 _ _ _ Shared01.fact248 («conditional_rule.sum-compact» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic21 _ _ _ Shared00.fact405 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(PrespectralSpace (sp12)) :=
  propLogic14 _ _ _ Shared01.fact237 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic14 _ _ _ Shared01.fact245 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic14 _ _ _ Shared01.fact256 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic14 _ _ _ Shared01.fact263 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Finite (sp12)) :=
  propLogic14 _ _ _ Shared01.fact257 («conditional_rule.sum-finite» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(Countable (sp12)) :=
  propLogic14 _ _ _ Shared01.fact254 («conditional_rule.sum-countable» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(FirstCountableTopology (sp12)) :=
  propLogic21 _ _ _ Shared00.fact404 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(SecondCountableTopology (sp12)) :=
  propLogic21 _ _ _ Shared00.fact408 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : ¬(BaireSpace (sp12)) :=
  propLogic21 _ _ _ Shared00.fact399 («conditional_rule.sum-baire» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact24 : T0Space (sp12) :=
  propLogic64 _ _ _ Shared01.fact261 Shared00.fact411 («conditional_rule.sum-t0» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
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
private theorem fact28 : T1Space (sp67) :=
  propLogic42 _ _ fact27 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact29 : TopologyByExample.TDSpace (sp67) :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp67)))
private theorem fact30 : TopologyByExample.TDSpace (sp51) :=
  propLogic18 _ _ _ Shared01.fact243 Shared03.fact751 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact31 : TopologyByExample.TDSpace (sp23) :=
  propLogic63 _ _ _ fact29 fact30 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (sp51)))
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
  propLogic21 _ _ _ Shared03.fact709 («conditional_rule.product-t1» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact35 : ¬(T1Space (sp23)) :=
  propLogic59 _ _ _ fact34 («conditional_rule.sum-t1» (X := (sp67)) (Y := (sp51)))
private theorem fact36 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h75 : Nonempty (sp68) := condition32
  have _h76 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic50 _ _ _ Shared01.fact258 («conditional_rule.product-kc-space-factors» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact37 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic59 _ _ _ fact36 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (sp51)))
private theorem fact38 : ¬(T2Space (sp51)) :=
  have _h81 : Nonempty (sp68) := condition32
  have _h82 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic14 _ _ _ Shared01.fact262 («conditional_rule.product-t2» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact39 : ¬(T2Space (sp23)) :=
  propLogic59 _ _ _ fact38 («conditional_rule.sum-t2» (X := (sp67)) (Y := (sp51)))
private theorem fact40 : ¬(TopologyByExample.DSpace (sp51)) :=
  have _h87 : Nonempty (sp68) := condition32
  have _h88 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic21 _ _ _ Shared03.fact201 («conditional_rule.product-d-space» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact41 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic59 _ _ _ fact40 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (sp51)))
private theorem fact42 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  have _h93 : Nonempty (sp68) := condition32
  have _h94 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic73 _ _ _ _ _ Shared03.fact702 («conditional_rule.product-well-filtered-transfers» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact43 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic59 _ _ _ fact42 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (sp51)))
private theorem fact44 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  have _h99 : Nonempty (sp68) := condition32
  have _h100 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic21 _ _ _ Shared03.fact703 («conditional_rule.product-sober» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact45 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic59 _ _ _ fact44 («conditional_rule.sum-sober» (X := (sp67)) (Y := (sp51)))
private theorem fact46 : ¬(LocallyPathConnectedSpace (sp67)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact47 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic1 _ _ fact46 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp67)))
private theorem fact48 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic58 _ _ _ fact47 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (sp51)))
private theorem fact49 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic11 _ _ _ fact29 fact47 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp67)))
private theorem fact50 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic58 _ _ _ fact49 («conditional_rule.sum-scott» (X := (sp67)) (Y := (sp51)))
private theorem fact51 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact52 : TopologyByExample.KCSpace (sp67) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ fact26 fact51 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact53 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact54 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact55 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact56 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact57 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic48 _ _ _ fact54 fact56 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact58 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic22 _ _ fact57 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact59 : ¬(PrespectralSpace (sp67)) :=
  propLogic5 _ _ _ fact52 fact58 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp67)))
private theorem fact60 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic1 _ _ fact59 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp67)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic58 _ _ _ fact60 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (sp51)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic11 _ _ _ fact29 fact47 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp67)))
private theorem fact63 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic58 _ _ _ fact62 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (sp51)))
private theorem fact64 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
private theorem fact65 : RegularSpace (sp67) :=
  propLogic101 _ _ _ _ fact26 fact64 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
private theorem fact66 : CompactSpace (sp67) :=
  propLogic17 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact67 : WeaklyLocallyCompactSpace (sp67) :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp67)))
private theorem fact68 : LocallyCompactSpace (sp67) :=
  propLogic18 _ _ _ fact65 fact67 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp67)))
private theorem fact69 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp67)))
private theorem fact70 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic18 _ _ _ Shared01.fact252 Shared03.fact191 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact71 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic63 _ _ _ fact69 fact70 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (sp51)))
private theorem fact72 : ¬(CompactSpace (sp51)) :=
  have _h147 : Nonempty (sp68) := condition32
  have _h148 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic14 _ _ _ Shared01.fact248 («conditional_rule.product-compact» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact73 : ¬(CompactSpace (sp23)) :=
  propLogic59 _ _ _ fact72 («conditional_rule.sum-compact» (X := (sp67)) (Y := (sp51)))
private theorem fact74 : LocallyCompactSpace (sp51) :=
  propLogic18 _ _ _ Shared01.fact251 Shared03.fact190 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact75 : LocallyCompactSpace (sp23) :=
  propLogic63 _ _ _ fact68 fact74 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (sp51)))
private theorem fact76 : ¬(PrespectralSpace (sp23)) :=
  propLogic58 _ _ _ fact59 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (sp51)))
private theorem fact77 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h159 : Nonempty (sp68) := condition32
  have _h160 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic60 _ _ _ _ _ Shared01.fact245 («conditional_rule.product-coherent-transfers» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact78 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic59 _ _ _ fact77 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (sp51)))
private theorem fact79 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact80 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact81 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact82 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic22 _ _ fact81 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact83 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic58 _ _ _ fact82 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (sp51)))
private theorem fact84 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic58 _ _ _ fact58 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (sp51)))
private theorem fact85 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact86 : ¬(Finite (sp67)) :=
  propLogic46 _ _ fact85 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact87 : ¬(Finite (sp23)) :=
  propLogic58 _ _ _ fact86 («conditional_rule.sum-finite» (X := (sp67)) (Y := (sp51)))
private theorem fact88 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact89 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact90 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact89 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact91 : ¬(Countable (sp67)) :=
  propLogic46 _ _ fact90 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact92 : ¬(Countable (sp23)) :=
  propLogic58 _ _ _ fact91 («conditional_rule.sum-countable» (X := (sp67)) (Y := (sp51)))
private theorem fact93 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact94 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact95 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic65 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact96 : ¬(FirstCountableTopology (sp67)) :=
  propLogic117 _ _ _ fact27 fact95 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact97 : ¬(FirstCountableTopology (sp23)) :=
  propLogic58 _ _ _ fact96 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (sp51)))
private theorem fact98 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact89 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact99 : ¬(SecondCountableTopology (sp67)) :=
  propLogic22 _ _ fact98 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact100 : ¬(SecondCountableTopology (sp23)) :=
  propLogic58 _ _ _ fact99 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (sp51)))
private theorem fact101 : ¬(BaireSpace (sp51)) :=
  have _h201 : Nonempty (sp68) := condition32
  have _h202 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic49 _ _ _ _ _ _ _ Shared03.fact675 («conditional_rule.product-baire-transfers» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact102 : ¬(BaireSpace (sp23)) :=
  propLogic59 _ _ _ fact101 («conditional_rule.sum-baire» (X := (sp67)) (Y := (sp51)))
private theorem fact103 : T0Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact104 : T0Space (sp67) :=
  propLogic42 _ _ fact103 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact105 : T0Space (sp51) :=
  propLogic18 _ _ _ Shared01.fact261 Shared03.fact241 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact106 : T0Space (sp23) :=
  propLogic63 _ _ _ fact104 fact105 («conditional_rule.sum-t0» (X := (sp67)) (Y := (sp51)))
private theorem fact107 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic12 _ _ _ Shared03.fact705 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact108 : ¬(T1Space (sp20)) :=
  propLogic12 _ _ _ Shared02.fact718 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition109 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h220 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h220
private theorem fact110 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h219 : Nonempty (sp68) := condition32
  have _h221 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic62 _ _ _ Shared02.fact16 («conditional_rule.product-kc-space-factors» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic15 _ _ _ fact110 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact112 : ¬(T2Space (sp43)) :=
  have _h226 : Nonempty (sp68) := condition32
  have _h227 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic59 _ _ _ Shared02.fact23 («conditional_rule.product-t2» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact113 : ¬(T2Space (sp20)) :=
  propLogic15 _ _ _ fact112 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact114 : TopologyByExample.DSpace (sp43) :=
  propLogic38 _ _ _ Shared01.fact255 Shared02.fact13 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact115 : TopologyByExample.DSpace (sp20) :=
  propLogic19 _ _ _ Shared02.fact702 fact114 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact116 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  have _h236 : Nonempty (sp68) := condition32
  have _h237 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic80 _ _ _ _ _ Shared03.fact230 («conditional_rule.product-well-filtered-transfers» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact117 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic15 _ _ _ fact116 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact118 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  have _h242 : Nonempty (sp68) := condition32
  have _h243 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic59 _ _ _ Shared03.fact231 («conditional_rule.product-sober» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact119 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic15 _ _ _ fact118 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact120 : ¬(AlexandrovDiscrete (sp43)) :=
  have _h248 : Nonempty (sp68) := condition32
  have _h249 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic59 _ _ _ Shared03.fact68 («conditional_rule.product-alexandrov» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact121 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic15 _ _ _ fact120 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact122 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  have _h254 : Nonempty (sp68) := condition32
  have _h255 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic80 _ _ _ _ _ Shared03.fact223 («conditional_rule.product-scott-transfers» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact123 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic15 _ _ _ fact122 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact124 : ¬(TopologyByExample.BSpace (sp43)) :=
  have _h260 : Nonempty (sp68) := condition32
  have _h261 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic59 _ _ _ Shared03.fact75 («conditional_rule.product-b-space» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic15 _ _ _ fact124 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact126 : ¬(TopologyByExample.CSpace (sp43)) :=
  have _h266 : Nonempty (sp68) := condition32
  have _h267 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic59 _ _ _ Shared03.fact74 («conditional_rule.product-c-space» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact127 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic15 _ _ _ fact126 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact128 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic38 _ _ _ Shared01.fact252 Shared03.fact101 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact129 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic19 _ _ _ Shared03.fact687 fact128 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact130 : ¬(CompactSpace (sp43)) :=
  have _h276 : Nonempty (sp68) := condition32
  have _h277 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic58 _ _ _ Shared01.fact248 («conditional_rule.product-compact» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : ¬(CompactSpace (sp20)) :=
  propLogic15 _ _ _ fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact132 : LocallyCompactSpace (sp43) :=
  propLogic38 _ _ _ Shared01.fact251 Shared03.fact100 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact133 : LocallyCompactSpace (sp20) :=
  propLogic19 _ _ _ Shared03.fact686 fact132 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact134 : ¬(PrespectralSpace (sp43)) :=
  have _h286 : Nonempty (sp68) := condition32
  have _h287 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic58 _ _ _ Shared01.fact237 («conditional_rule.product-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(PrespectralSpace (sp20)) :=
  propLogic15 _ _ _ fact134 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact136 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have _h292 : Nonempty (sp68) := condition32
  have _h293 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic61 _ _ _ _ _ Shared01.fact245 («conditional_rule.product-coherent-transfers» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic15 _ _ _ fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have _h298 : Nonempty (sp68) := condition32
  have _h299 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic58 _ _ _ Shared01.fact256 («conditional_rule.product-noetherian» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic15 _ _ _ fact138 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h304 : Nonempty (sp68) := condition32
  have _h305 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic59 _ _ _ Shared02.fact25 («conditional_rule.product-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic15 _ _ _ fact140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact142 : ¬(Finite (sp43)) :=
  have _h310 : Nonempty (sp68) := condition32
  have _h311 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic59 _ _ _ Shared03.fact205 («conditional_rule.product-finite» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact143 : ¬(Finite (sp20)) :=
  propLogic15 _ _ _ fact142 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact144 : ¬(Countable (sp43)) :=
  have _h316 : Nonempty (sp68) := condition32
  have _h317 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic58 _ _ _ Shared01.fact254 («conditional_rule.product-countable» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : ¬(Countable (sp20)) :=
  propLogic15 _ _ _ fact144 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact146 : ¬(FirstCountableTopology (sp43)) :=
  have _h322 : Nonempty (sp68) := condition32
  propLogic22 _ _ Shared03.fact67 («conditional_rule.product-first-countable-second-factor» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : ¬(FirstCountableTopology (sp20)) :=
  propLogic15 _ _ _ fact146 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact148 : ¬(SecondCountableTopology (sp43)) :=
  have _h327 : Nonempty (sp68) := condition32
  propLogic22 _ _ Shared03.fact139 («conditional_rule.product-second-countable-second-factor» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(SecondCountableTopology (sp20)) :=
  propLogic15 _ _ _ fact148 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact150 : ¬(BaireSpace (sp43)) :=
  have _h332 : Nonempty (sp68) := condition32
  have _h333 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic79 _ _ _ _ _ _ _ Shared02.fact4 («conditional_rule.product-baire-transfers» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : ¬(BaireSpace (sp20)) :=
  propLogic15 _ _ _ fact150 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact152 : T0Space (sp43) :=
  propLogic38 _ _ _ Shared01.fact261 Shared03.fact152 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact153 : T0Space (sp20) :=
  propLogic19 _ _ _ Shared03.fact707 fact152 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact154 : TopologyByExample.TDSpace (sp43) :=
  propLogic38 _ _ _ Shared01.fact243 Shared02.fact21 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact155 : T1Space (sp43) :=
  propLogic38 _ _ _ Shared01.fact242 Shared03.fact151 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact157 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact158 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact159 : TopologyByExample.TDSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact41 fact158 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact160 : T1Space (sp62) :=
  propLogic64 _ _ _ Shared00.fact37 fact157 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact161 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact162 : TopologyByExample.KCSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact27 fact161 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact163 : T2Space (sp62) :=
  propLogic64 _ _ _ Shared00.fact26 fact156 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact164 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact165 : TopologyByExample.DSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact38 fact164 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact166 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact167 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact43 fact166 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact168 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact169 : TopologyByExample.SoberSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact35 fact168 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact170 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic14 _ _ _ Shared00.fact16 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact171 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic14 _ _ _ Shared00.fact42 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact172 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic14 _ _ _ Shared00.fact20 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact173 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic14 _ _ _ Shared00.fact19 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact174 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic14 _ _ _ Shared00.fact36 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact175 : ¬(CompactSpace (sp62)) :=
  propLogic14 _ _ _ Shared00.fact32 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact176 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic14 _ _ _ Shared00.fact33 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact177 : ¬(PrespectralSpace (sp62)) :=
  propLogic14 _ _ _ Shared00.fact34 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact178 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact179 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact28 fact178 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact180 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic14 _ _ _ Shared00.fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact181 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact182 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact181 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact183 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact182 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact184 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact183 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact185 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic21 _ _ _ fact184 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact186 : ¬(Finite (sp62)) :=
  propLogic14 _ _ _ Shared00.fact39 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact187 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact188 : Countable (sp62) :=
  propLogic64 _ _ _ Shared00.fact17 fact187 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact189 : ¬(FirstCountableTopology (sp62)) :=
  propLogic14 _ _ _ Shared00.fact15 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact190 : ¬(SecondCountableTopology (sp62)) :=
  propLogic14 _ _ _ Shared00.fact18 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact191 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact192 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic53 _ _ _ _ fact187 fact157 fact191 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition193 : Nonempty TopologyByExample.KirchSpace := by
  have h412 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h412
private theorem fact194 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h413 : Nonempty TopologyByExample.KirchSpace := condition193
  propLogic1 _ _ fact192 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact195 : ¬(BaireSpace (sp62)) :=
  propLogic21 _ _ _ fact194 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact196 : T0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact197 : T0Space (sp62) :=
  propLogic64 _ _ _ Shared00.fact24 fact196 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact198 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic59 _ _ _ Shared01.fact768 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact199 : ¬(T1Space (sp27)) :=
  propLogic59 _ _ _ Shared01.fact771 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact200 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic59 _ _ _ Shared01.fact761 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact201 : ¬(T2Space (sp27)) :=
  propLogic59 _ _ _ Shared01.fact772 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact202 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic59 _ _ _ Shared01.fact757 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact203 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic59 _ _ _ Shared01.fact773 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact204 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic59 _ _ _ Shared01.fact766 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact205 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic58 _ _ _ Shared02.fact349 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact206 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact375 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact207 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact208 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact209 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic63 _ _ _ Shared02.fact367 Shared01.fact755 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact210 : ¬(CompactSpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact211 : LocallyCompactSpace (sp27) :=
  propLogic63 _ _ _ Shared02.fact366 Shared01.fact762 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact212 : ¬(PrespectralSpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact213 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic59 _ _ _ Shared01.fact751 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact214 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact374 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact215 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic58 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact216 : ¬(Finite (sp27)) :=
  propLogic58 _ _ _ Shared02.fact372 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact217 : ¬(Countable (sp27)) :=
  propLogic58 _ _ _ Shared02.fact370 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact218 : FirstCountableTopology (sp27) :=
  propLogic63 _ _ _ Shared02.fact373 Shared01.fact760 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact219 : ¬(SecondCountableTopology (sp27)) :=
  propLogic58 _ _ _ Shared02.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact220 : ¬(BaireSpace (sp27)) :=
  propLogic59 _ _ _ Shared01.fact750 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact221 : T0Space (sp27) :=
  propLogic63 _ _ _ Shared02.fact378 Shared01.fact769 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact222 : TopologyByExample.TDSpace (sp34) :=
  propLogic19 _ _ _ Shared02.fact362 Shared01.fact564 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact223 : ¬(T1Space (sp34)) :=
  propLogic15 _ _ _ Shared01.fact567 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact224 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic15 _ _ _ Shared01.fact557 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact225 : ¬(T2Space (sp34)) :=
  propLogic15 _ _ _ Shared01.fact568 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact226 : TopologyByExample.DSpace (sp34) :=
  propLogic19 _ _ _ Shared02.fact371 Shared01.fact554 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact227 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic15 _ _ _ Shared01.fact569 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact228 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic15 _ _ _ Shared01.fact563 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact229 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic12 _ _ _ Shared02.fact349 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact230 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic12 _ _ _ Shared02.fact375 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact231 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic12 _ _ _ Shared02.fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact232 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic12 _ _ _ Shared02.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact233 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic19 _ _ _ Shared02.fact367 Shared01.fact551 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact234 : ¬(CompactSpace (sp34)) :=
  propLogic12 _ _ _ Shared02.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact235 : LocallyCompactSpace (sp34) :=
  propLogic19 _ _ _ Shared02.fact366 Shared01.fact558 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact236 : ¬(PrespectralSpace (sp34)) :=
  propLogic12 _ _ _ Shared02.fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact237 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic15 _ _ _ Shared01.fact548 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact238 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic12 _ _ _ Shared02.fact374 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact239 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic12 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact240 : ¬(Finite (sp34)) :=
  propLogic12 _ _ _ Shared02.fact372 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact241 : ¬(Countable (sp34)) :=
  propLogic12 _ _ _ Shared02.fact370 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact242 : FirstCountableTopology (sp34) :=
  propLogic19 _ _ _ Shared02.fact373 Shared01.fact556 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact243 : ¬(SecondCountableTopology (sp34)) :=
  propLogic12 _ _ _ Shared02.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact244 : ¬(BaireSpace (sp34)) :=
  propLogic15 _ _ _ Shared01.fact546 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact245 : T0Space (sp34) :=
  propLogic19 _ _ _ Shared02.fact378 Shared01.fact565 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact246 : TopologyByExample.TDSpace (sp39) :=
  propLogic19 _ _ _ Shared02.fact362 Shared03.fact612 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact247 : T1Space (sp39) :=
  propLogic19 _ _ _ Shared02.fact345 Shared03.fact615 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact248 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic15 _ _ _ Shared03.fact603 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact249 : ¬(T2Space (sp39)) :=
  propLogic15 _ _ _ Shared03.fact616 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact250 : TopologyByExample.DSpace (sp39) :=
  propLogic19 _ _ _ Shared02.fact371 Shared03.fact598 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact251 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic15 _ _ _ Shared03.fact617 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact252 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic15 _ _ _ Shared03.fact610 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact253 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic12 _ _ _ Shared02.fact349 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact254 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic12 _ _ _ Shared02.fact375 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact255 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic12 _ _ _ Shared02.fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact256 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic12 _ _ _ Shared02.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact257 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic19 _ _ _ Shared02.fact367 Shared03.fact595 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact258 : ¬(CompactSpace (sp39)) :=
  propLogic12 _ _ _ Shared02.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact259 : LocallyCompactSpace (sp39) :=
  propLogic19 _ _ _ Shared02.fact366 Shared03.fact604 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact260 : ¬(PrespectralSpace (sp39)) :=
  propLogic12 _ _ _ Shared02.fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact261 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic15 _ _ _ Shared03.fact587 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact262 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic12 _ _ _ Shared02.fact374 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact263 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic12 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact264 : ¬(Finite (sp39)) :=
  propLogic12 _ _ _ Shared02.fact372 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact265 : ¬(Countable (sp39)) :=
  propLogic12 _ _ _ Shared02.fact370 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact266 : FirstCountableTopology (sp39) :=
  propLogic19 _ _ _ Shared02.fact373 Shared03.fact602 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact267 : ¬(SecondCountableTopology (sp39)) :=
  propLogic12 _ _ _ Shared02.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact268 : ¬(BaireSpace (sp39)) :=
  propLogic15 _ _ _ Shared03.fact585 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact269 : T0Space (sp39) :=
  propLogic19 _ _ _ Shared02.fact378 Shared03.fact614 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact270 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic16 _ _ fact198 («conditional_rule.open-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition271 : Nonempty TopologyByExample.LongRay := by
  have h568 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition272 : Nonempty (sp27) := by
  have h569 : Nonempty TopologyByExample.LongRay := condition271
  let : Nonempty TopologyByExample.LongRay := h569
  have h567 : Nonempty (sp27) := inferInstance
  exact h567
private theorem fact273 : ¬(T1Space (sp8)) :=
  have _h570 : Nonempty (sp27) := condition272
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact274 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h573 : Nonempty (sp27) := condition272
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact275 : ¬(T2Space (sp8)) :=
  have _h576 : Nonempty (sp27) := condition272
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact276 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic16 _ _ fact202 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact277 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic16 _ _ fact203 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact278 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic16 _ _ fact204 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact279 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic16 _ _ fact205 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact280 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic16 _ _ fact206 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact281 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic16 _ _ fact207 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact282 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic16 _ _ fact208 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact283 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic20 _ _ fact209 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact284 : CompactSpace (sp8) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact285 : LocallyCompactSpace (sp8) :=
  propLogic20 _ _ fact211 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact286 : ¬(PrespectralSpace (sp8)) :=
  propLogic16 _ _ fact212 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact287 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic16 _ _ fact213 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact288 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic16 _ _ fact214 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact289 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h605 : Nonempty (sp27) := condition272
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact290 : ¬(Finite (sp8)) :=
  propLogic16 _ _ fact216 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact291 : ¬(Countable (sp8)) :=
  propLogic16 _ _ fact217 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact292 : FirstCountableTopology (sp8) :=
  propLogic20 _ _ fact218 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact293 : ¬(SecondCountableTopology (sp8)) :=
  propLogic16 _ _ fact219 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact294 : ¬(BaireSpace (sp8)) :=
  propLogic16 _ _ fact220 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact295 : T0Space (sp8) :=
  propLogic20 _ _ fact221 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact296 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic21 _ _ _ Shared03.fact1097 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact297 : ¬(T1Space (sp61)) :=
  propLogic21 _ _ _ Shared02.fact834 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact298 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic21 _ _ _ Shared02.fact829 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact299 : ¬(T2Space (sp61)) :=
  propLogic21 _ _ _ Shared02.fact835 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact300 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic21 _ _ _ Shared03.fact1087 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact301 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic21 _ _ _ Shared03.fact1094 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact302 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic21 _ _ _ Shared03.fact1095 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact303 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic14 _ _ _ Shared02.fact349 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact304 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic14 _ _ _ Shared02.fact375 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact305 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic14 _ _ _ Shared02.fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact306 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic14 _ _ _ Shared02.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact307 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic64 _ _ _ Shared02.fact367 Shared03.fact1085 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact308 : ¬(CompactSpace (sp61)) :=
  propLogic14 _ _ _ Shared02.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact309 : LocallyCompactSpace (sp61) :=
  propLogic64 _ _ _ Shared02.fact366 Shared03.fact1084 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact310 : ¬(PrespectralSpace (sp61)) :=
  propLogic14 _ _ _ Shared02.fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact311 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic64 _ _ _ Shared02.fact364 Shared03.fact1077 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact312 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic14 _ _ _ Shared02.fact374 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact313 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic14 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact314 : ¬(Finite (sp61)) :=
  propLogic14 _ _ _ Shared02.fact372 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact315 : ¬(Countable (sp61)) :=
  propLogic14 _ _ _ Shared02.fact370 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact316 : FirstCountableTopology (sp61) :=
  propLogic64 _ _ _ Shared02.fact373 Shared03.fact1089 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact317 : ¬(SecondCountableTopology (sp61)) :=
  propLogic14 _ _ _ Shared02.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact318 : ¬(BaireSpace (sp61)) :=
  propLogic21 _ _ _ Shared03.fact1074 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact319 : T0Space (sp61) :=
  propLogic64 _ _ _ Shared02.fact378 Shared03.fact1066 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact320 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic15 _ _ _ Shared01.fact1102 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact321 : ¬(T1Space (sp42)) :=
  propLogic15 _ _ _ Shared00.fact576 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact322 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic15 _ _ _ Shared00.fact566 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact323 : ¬(T2Space (sp42)) :=
  propLogic15 _ _ _ Shared00.fact578 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact324 : TopologyByExample.DSpace (sp42) :=
  propLogic19 _ _ _ Shared02.fact371 Shared01.fact1087 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact325 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic15 _ _ _ Shared01.fact1106 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact326 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic15 _ _ _ Shared01.fact1100 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact327 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic12 _ _ _ Shared02.fact349 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact328 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic12 _ _ _ Shared02.fact375 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact329 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic12 _ _ _ Shared02.fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact330 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic12 _ _ _ Shared02.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact331 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic19 _ _ _ Shared02.fact367 Shared01.fact1084 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact332 : ¬(CompactSpace (sp42)) :=
  propLogic12 _ _ _ Shared02.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact333 : LocallyCompactSpace (sp42) :=
  propLogic19 _ _ _ Shared02.fact366 Shared01.fact1093 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact334 : ¬(PrespectralSpace (sp42)) :=
  propLogic12 _ _ _ Shared02.fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact335 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic19 _ _ _ Shared02.fact364 Shared01.fact1079 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact336 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic12 _ _ _ Shared02.fact374 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact337 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic12 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact338 : ¬(Finite (sp42)) :=
  propLogic12 _ _ _ Shared02.fact372 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact339 : ¬(Countable (sp42)) :=
  propLogic12 _ _ _ Shared02.fact370 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact340 : FirstCountableTopology (sp42) :=
  propLogic19 _ _ _ Shared02.fact373 Shared01.fact1091 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact341 : ¬(SecondCountableTopology (sp42)) :=
  propLogic12 _ _ _ Shared02.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact342 : ¬(BaireSpace (sp42)) :=
  propLogic15 _ _ _ Shared00.fact544 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact343 : T0Space (sp42) :=
  propLogic19 _ _ _ Shared02.fact378 Shared01.fact1104 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact344 : TopologyByExample.TDSpace (sp47) :=
  propLogic64 _ _ _ Shared02.fact362 Shared01.fact305 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact345 : ¬(T1Space (sp47)) :=
  propLogic21 _ _ _ Shared01.fact307 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact346 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic21 _ _ _ Shared01.fact300 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact347 : ¬(T2Space (sp47)) :=
  propLogic21 _ _ _ Shared01.fact308 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact348 : TopologyByExample.DSpace (sp47) :=
  propLogic64 _ _ _ Shared02.fact371 Shared01.fact297 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact349 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic21 _ _ _ Shared01.fact309 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact350 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic21 _ _ _ Shared01.fact304 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact351 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic14 _ _ _ Shared02.fact349 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact352 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic14 _ _ _ Shared02.fact375 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact353 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic14 _ _ _ Shared02.fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact354 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic14 _ _ _ Shared02.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact355 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic64 _ _ _ Shared02.fact367 Shared01.fact295 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact356 : ¬(CompactSpace (sp47)) :=
  propLogic14 _ _ _ Shared02.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact357 : LocallyCompactSpace (sp47) :=
  propLogic64 _ _ _ Shared02.fact366 Shared01.fact301 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact358 : ¬(PrespectralSpace (sp47)) :=
  propLogic14 _ _ _ Shared02.fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact359 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic64 _ _ _ Shared02.fact364 Shared01.fact293 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact360 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic14 _ _ _ Shared02.fact374 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact361 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic14 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact362 : ¬(Finite (sp47)) :=
  propLogic14 _ _ _ Shared02.fact372 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact363 : ¬(Countable (sp47)) :=
  propLogic14 _ _ _ Shared02.fact370 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact364 : FirstCountableTopology (sp47) :=
  propLogic64 _ _ _ Shared02.fact373 Shared01.fact299 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact365 : ¬(SecondCountableTopology (sp47)) :=
  propLogic14 _ _ _ Shared02.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact366 : ¬(BaireSpace (sp47)) :=
  propLogic21 _ _ _ Shared01.fact291 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact367 : T0Space (sp47) :=
  propLogic64 _ _ _ Shared02.fact378 Shared01.fact306 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact368 : TopologyByExample.TDSpace (sp66) :=
  propLogic63 _ _ _ Shared02.fact362 Shared03.fact611 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact369 : T1Space (sp66) :=
  propLogic63 _ _ _ Shared02.fact345 Shared03.fact581 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact370 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic59 _ _ _ Shared02.fact709 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact371 : ¬(T2Space (sp66)) :=
  propLogic59 _ _ _ Shared02.fact720 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact372 : TopologyByExample.DSpace (sp66) :=
  propLogic63 _ _ _ Shared02.fact371 Shared03.fact597 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact373 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic59 _ _ _ Shared03.fact608 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact374 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic59 _ _ _ Shared03.fact609 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact375 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic59 _ _ _ Shared02.fact663 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact376 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic59 _ _ _ Shared02.fact684 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact377 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic59 _ _ _ Shared02.fact666 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact378 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic59 _ _ _ Shared02.fact665 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact379 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic63 _ _ _ Shared02.fact367 Shared03.fact594 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact380 : ¬(CompactSpace (sp66)) :=
  propLogic58 _ _ _ Shared02.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact381 : LocallyCompactSpace (sp66) :=
  propLogic63 _ _ _ Shared02.fact366 Shared03.fact593 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact382 : ¬(PrespectralSpace (sp66)) :=
  propLogic58 _ _ _ Shared02.fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact383 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic63 _ _ _ Shared02.fact364 Shared01.fact16 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact384 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic58 _ _ _ Shared02.fact374 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact385 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic59 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact386 : ¬(Finite (sp66)) :=
  propLogic59 _ _ _ Shared02.fact706 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact387 : ¬(Countable (sp66)) :=
  propLogic58 _ _ _ Shared02.fact370 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact388 : FirstCountableTopology (sp66) :=
  propLogic63 _ _ _ Shared02.fact373 Shared03.fact601 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact389 : ¬(SecondCountableTopology (sp66)) :=
  propLogic58 _ _ _ Shared02.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact390 : ¬(BaireSpace (sp66)) :=
  propLogic59 _ _ _ Shared03.fact584 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact391 : T0Space (sp66) :=
  propLogic63 _ _ _ Shared02.fact378 Shared03.fact613 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact392 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic16 _ _ fact296 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition393 : Nonempty (sp61) := by
  have h815 : Nonempty TopologyByExample.LongRay := condition271
  let : Nonempty TopologyByExample.LongRay := h815
  have h814 : Nonempty (sp61) := inferInstance
  exact h814
private theorem fact394 : ¬(T1Space (sp37)) :=
  have _h816 : Nonempty (sp61) := condition393
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact395 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h819 : Nonempty (sp61) := condition393
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact396 : ¬(T2Space (sp37)) :=
  have _h822 : Nonempty (sp61) := condition393
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact397 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic16 _ _ fact300 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact398 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic16 _ _ fact301 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact399 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic16 _ _ fact302 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact400 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic16 _ _ fact303 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact401 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic16 _ _ fact304 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact402 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic16 _ _ fact305 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact403 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic16 _ _ fact306 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact404 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic20 _ _ fact307 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact405 : CompactSpace (sp37) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact406 : LocallyCompactSpace (sp37) :=
  propLogic20 _ _ fact309 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact407 : ¬(PrespectralSpace (sp37)) :=
  propLogic16 _ _ fact310 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact408 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic20 _ _ fact311 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact409 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic16 _ _ fact312 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact410 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h851 : Nonempty (sp61) := condition393
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact411 : ¬(Finite (sp37)) :=
  propLogic16 _ _ fact314 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact412 : ¬(Countable (sp37)) :=
  propLogic16 _ _ fact315 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact413 : FirstCountableTopology (sp37) :=
  propLogic20 _ _ fact316 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact414 : ¬(SecondCountableTopology (sp37)) :=
  propLogic16 _ _ fact317 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact415 : ¬(BaireSpace (sp37)) :=
  propLogic16 _ _ fact318 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact416 : T0Space (sp37) :=
  propLogic20 _ _ fact319 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact417 : TopologyByExample.TDSpace (sp48) :=
  propLogic20 _ _ fact368 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition418 : Nonempty (sp66) := by
  have h869 : Nonempty TopologyByExample.LongRay := condition271
  let : Nonempty TopologyByExample.LongRay := h869
  have h868 : Nonempty (sp66) := inferInstance
  exact h868
private theorem fact419 : ¬(T1Space (sp48)) :=
  have _h870 : Nonempty (sp66) := condition418
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact420 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h873 : Nonempty (sp66) := condition418
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact421 : ¬(T2Space (sp48)) :=
  have _h876 : Nonempty (sp66) := condition418
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact422 : TopologyByExample.DSpace (sp48) :=
  propLogic20 _ _ fact372 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact423 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic16 _ _ fact373 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact424 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic16 _ _ fact374 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact425 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic16 _ _ fact375 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact426 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic16 _ _ fact376 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact427 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic16 _ _ fact377 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact428 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic16 _ _ fact378 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact429 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic20 _ _ fact379 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact430 : CompactSpace (sp48) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact431 : LocallyCompactSpace (sp48) :=
  propLogic20 _ _ fact381 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact432 : ¬(PrespectralSpace (sp48)) :=
  propLogic16 _ _ fact382 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact433 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic20 _ _ fact383 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact434 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic16 _ _ fact384 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact435 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h905 : Nonempty (sp66) := condition418
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact436 : ¬(Finite (sp48)) :=
  propLogic16 _ _ fact386 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact437 : ¬(Countable (sp48)) :=
  propLogic16 _ _ fact387 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact438 : FirstCountableTopology (sp48) :=
  propLogic20 _ _ fact388 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact439 : ¬(SecondCountableTopology (sp48)) :=
  propLogic16 _ _ fact389 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact440 : ¬(BaireSpace (sp48)) :=
  propLogic16 _ _ fact390 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact441 : T0Space (sp48) :=
  propLogic20 _ _ fact391 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact442 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h920 : Nonempty (sp68) := condition32
  have _h921 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic14 _ _ _ Shared01.fact239 («conditional_rule.product-alexandrov» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact443 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h924 : Nonempty (sp68) := condition32
  have _h925 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic24 _ _ _ _ _ Shared01.fact259 («conditional_rule.product-scott-transfers» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact444 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h928 : Nonempty (sp68) := condition32
  have _h929 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic14 _ _ _ Shared01.fact238 («conditional_rule.product-b-space» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact445 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h932 : Nonempty (sp68) := condition32
  have _h933 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic14 _ _ _ Shared01.fact244 («conditional_rule.product-c-space» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact446 : ¬(PrespectralSpace (sp51)) :=
  have _h936 : Nonempty (sp68) := condition32
  have _h937 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic14 _ _ _ Shared01.fact237 («conditional_rule.product-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact447 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h940 : Nonempty (sp68) := condition32
  have _h941 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic14 _ _ _ Shared01.fact256 («conditional_rule.product-noetherian» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact448 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h944 : Nonempty (sp68) := condition32
  have _h945 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic14 _ _ _ Shared01.fact263 («conditional_rule.product-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact449 : ¬(Finite (sp51)) :=
  have _h948 : Nonempty (sp68) := condition32
  have _h949 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic14 _ _ _ Shared01.fact257 («conditional_rule.product-finite» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact450 : ¬(Countable (sp51)) :=
  have _h952 : Nonempty (sp68) := condition32
  have _h953 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic14 _ _ _ Shared01.fact254 («conditional_rule.product-countable» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact451 : FirstCountableTopology (sp68) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact452 : FirstCountableTopology (sp51) :=
  propLogic18 _ _ _ fact451 Shared03.fact744 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact453 : SecondCountableTopology (sp68) :=
  have h960 : Finite Bool := inferInstance
  let : Finite Bool := h960
  have h961 : Countable Bool := (by
    let I := Bool
    let h_finite := h960
    exact (inferInstance))
  let : Countable Bool := h961
  (by
    let I := Bool
    let h_finite := h960
    let h_countable := h961
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact454 : SecondCountableTopology (sp51) :=
  propLogic18 _ _ _ fact453 Shared03.fact1055 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact455 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic15 _ _ _ Shared01.fact1102 («conditional_rule.sum-t-d» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact456 : ¬(T1Space (sp30)) :=
  propLogic15 _ _ _ Shared00.fact576 («conditional_rule.sum-t1» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact457 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic12 _ _ _ Shared01.fact258 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact458 : ¬(T2Space (sp30)) :=
  propLogic12 _ _ _ Shared01.fact262 («conditional_rule.sum-t2» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact459 : TopologyByExample.DSpace (sp30) :=
  propLogic19 _ _ _ Shared01.fact255 Shared01.fact1087 («conditional_rule.sum-d-space» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact460 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic15 _ _ _ Shared01.fact1106 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact461 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic15 _ _ _ Shared01.fact1100 («conditional_rule.sum-sober» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact462 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic12 _ _ _ Shared01.fact239 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact463 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic12 _ _ _ Shared01.fact259 («conditional_rule.sum-scott» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact464 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic12 _ _ _ Shared01.fact238 («conditional_rule.sum-b-space» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact465 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic12 _ _ _ Shared01.fact244 («conditional_rule.sum-c-space» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact466 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic19 _ _ _ Shared01.fact252 Shared01.fact1084 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact467 : ¬(CompactSpace (sp30)) :=
  propLogic12 _ _ _ Shared01.fact248 («conditional_rule.sum-compact» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact468 : LocallyCompactSpace (sp30) :=
  propLogic19 _ _ _ Shared01.fact251 Shared01.fact1093 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact469 : ¬(PrespectralSpace (sp30)) :=
  propLogic12 _ _ _ Shared01.fact237 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact470 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic12 _ _ _ Shared01.fact245 («conditional_rule.sum-coherent» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact471 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic12 _ _ _ Shared01.fact256 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact472 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic12 _ _ _ Shared01.fact263 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact473 : ¬(Finite (sp30)) :=
  propLogic12 _ _ _ Shared01.fact257 («conditional_rule.sum-finite» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact474 : ¬(Countable (sp30)) :=
  propLogic12 _ _ _ Shared01.fact254 («conditional_rule.sum-countable» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact475 : FirstCountableTopology (sp30) :=
  propLogic19 _ _ _ fact451 Shared01.fact1091 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact476 : SecondCountableTopology (sp30) :=
  propLogic19 _ _ _ fact453 Shared01.fact1098 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact477 : ¬(BaireSpace (sp30)) :=
  propLogic15 _ _ _ Shared00.fact544 («conditional_rule.sum-baire» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact478 : T0Space (sp30) :=
  propLogic19 _ _ _ Shared01.fact261 Shared01.fact1104 («conditional_rule.sum-t0» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact479 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact147 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact480 : ¬(T1Space (sp6)) :=
  propLogic12 _ _ _ Shared02.fact1035 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact481 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic12 _ _ _ Shared02.fact1025 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact482 : ¬(T2Space (sp6)) :=
  propLogic12 _ _ _ Shared02.fact1037 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact483 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic15 _ _ _ Shared01.fact451 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact484 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic15 _ _ _ fact483 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact485 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic15 _ _ _ Shared01.fact472 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact486 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic15 _ _ _ fact485 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact487 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic15 _ _ _ Shared01.fact466 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact488 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic15 _ _ _ fact487 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact489 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic12 _ _ _ Shared03.fact516 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact490 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic15 _ _ _ Shared01.fact461 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact491 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic15 _ _ _ fact490 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact492 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic15 _ _ _ Shared01.fact440 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact493 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic15 _ _ _ fact492 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact494 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic15 _ _ _ Shared01.fact443 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact495 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic15 _ _ _ fact494 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact496 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic19 _ _ _ Shared03.fact896 Shared01.fact448 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact497 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic19 _ _ _ Shared03.fact105 fact496 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact498 : ¬(CompactSpace (sp25)) :=
  propLogic12 _ _ _ Shared03.fact887 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact499 : ¬(CompactSpace (sp6)) :=
  propLogic15 _ _ _ fact498 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact500 : LocallyCompactSpace (sp25) :=
  propLogic19 _ _ _ Shared03.fact895 Shared01.fact458 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact501 : LocallyCompactSpace (sp6) :=
  propLogic19 _ _ _ Shared03.fact104 fact500 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact502 : PrespectralSpace (sp25) :=
  propLogic19 _ _ _ Shared03.fact891 Shared01.fact447 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact503 : PrespectralSpace (sp6) :=
  propLogic19 _ _ _ Shared03.fact535 fact502 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact504 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic15 _ _ _ Shared01.fact444 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact505 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic15 _ _ _ fact504 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact506 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic12 _ _ _ Shared03.fact913 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact507 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic15 _ _ _ fact506 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact508 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic12 _ _ _ Shared02.fact1041 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact509 : ¬(Finite (sp6)) :=
  propLogic12 _ _ _ Shared03.fact958 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact510 : ¬(Countable (sp25)) :=
  propLogic15 _ _ _ Shared01.fact450 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact511 : ¬(Countable (sp6)) :=
  propLogic15 _ _ _ fact510 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact512 : FirstCountableTopology (sp25) :=
  propLogic19 _ _ _ Shared03.fact902 Shared01.fact455 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact513 : FirstCountableTopology (sp6) :=
  propLogic19 _ _ _ Shared03.fact550 fact512 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact514 : SecondCountableTopology (sp25) :=
  propLogic19 _ _ _ Shared03.fact921 Shared01.fact463 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact515 : SecondCountableTopology (sp6) :=
  propLogic19 _ _ _ Shared03.fact549 fact514 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact516 : ¬(BaireSpace (sp25)) :=
  propLogic15 _ _ _ Shared01.fact442 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact517 : ¬(BaireSpace (sp6)) :=
  propLogic15 _ _ _ fact516 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact518 : T0Space (sp25) :=
  propLogic19 _ _ _ Shared03.fact924 Shared01.fact468 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact519 : T0Space (sp6) :=
  propLogic19 _ _ _ Shared03.fact153 fact518 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact520 : TopologyByExample.TDSpace (sp25) :=
  propLogic19 _ _ _ Shared02.fact338 Shared01.fact467 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact521 : ¬(T1Space (sp25)) :=
  propLogic12 _ _ _ Shared03.fact929 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact522 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic12 _ _ _ Shared03.fact910 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact523 : ¬(T2Space (sp25)) :=
  propLogic12 _ _ _ Shared03.fact934 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact524 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic15 _ _ _ Shared01.fact439 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact525 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic12 _ _ _ Shared03.fact909 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact526 : ¬(Finite (sp25)) :=
  propLogic12 _ _ _ Shared03.fact900 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact527 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic14 _ _ _ Shared01.fact1102 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact528 : ¬(T1Space (sp10)) :=
  propLogic14 _ _ _ Shared00.fact576 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact529 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic14 _ _ _ Shared00.fact566 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact530 : ¬(T2Space (sp10)) :=
  propLogic14 _ _ _ Shared00.fact578 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact531 : TopologyByExample.DSpace (sp50) :=
  propLogic38 _ _ _ Shared03.fact916 Shared03.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact532 : TopologyByExample.DSpace (sp10) :=
  propLogic64 _ _ _ Shared01.fact1087 fact531 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact533 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic14 _ _ _ Shared01.fact1106 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact534 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic14 _ _ _ Shared01.fact1100 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact535 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic14 _ _ _ Shared01.fact1072 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact536 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic14 _ _ _ Shared01.fact1096 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact537 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic14 _ _ _ Shared01.fact1074 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact538 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic14 _ _ _ Shared01.fact1076 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact539 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic38 _ _ _ Shared03.fact896 Shared03.fact13 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact540 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic64 _ _ _ Shared01.fact1084 fact539 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition541 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1137 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition542 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1139 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1139
private theorem fact543 : ¬(CompactSpace (sp50)) :=
  have _h1138 : Nonempty TopologyByExample.KhalimskyLine := condition541
  have _h1140 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition542
  propLogic58 _ _ _ Shared03.fact887 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact544 : ¬(CompactSpace (sp10)) :=
  propLogic21 _ _ _ fact543 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact545 : LocallyCompactSpace (sp50) :=
  propLogic38 _ _ _ Shared03.fact895 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact546 : LocallyCompactSpace (sp10) :=
  propLogic64 _ _ _ Shared01.fact1093 fact545 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact547 : PrespectralSpace (sp50) :=
  propLogic38 _ _ _ Shared03.fact891 Shared03.fact6 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact548 : PrespectralSpace (sp10) :=
  propLogic64 _ _ _ Shared01.fact1082 fact547 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact549 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h1153 : Nonempty TopologyByExample.KhalimskyLine := condition541
  have _h1154 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition542
  propLogic57 _ _ _ _ _ Shared03.fact11 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact550 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic21 _ _ _ fact549 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact551 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h1159 : Nonempty TopologyByExample.KhalimskyLine := condition541
  have _h1160 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition542
  propLogic59 _ _ _ Shared03.fact20 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact552 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic21 _ _ _ fact551 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact553 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic14 _ _ _ Shared00.fact582 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact554 : ¬(Finite (sp10)) :=
  propLogic14 _ _ _ Shared01.fact1089 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact555 : ¬(Countable (sp50)) :=
  have _h1169 : Nonempty TopologyByExample.KhalimskyLine := condition541
  have _h1170 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition542
  propLogic59 _ _ _ Shared03.fact14 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact556 : ¬(Countable (sp10)) :=
  propLogic21 _ _ _ fact555 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact557 : FirstCountableTopology (sp50) :=
  propLogic38 _ _ _ Shared03.fact902 Shared03.fact18 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact558 : FirstCountableTopology (sp10) :=
  propLogic64 _ _ _ Shared01.fact1091 fact557 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact559 : SecondCountableTopology (sp50) :=
  propLogic38 _ _ _ Shared03.fact921 Shared03.fact17 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact560 : SecondCountableTopology (sp10) :=
  propLogic64 _ _ _ Shared01.fact1098 fact559 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact561 : ¬(BaireSpace (sp10)) :=
  propLogic14 _ _ _ Shared00.fact544 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact562 : T0Space (sp50) :=
  propLogic38 _ _ _ Shared03.fact924 Shared03.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact563 : T0Space (sp10) :=
  propLogic64 _ _ _ Shared01.fact1104 fact562 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact564 : TopologyByExample.TDSpace (sp33) :=
  propLogic19 _ _ _ Shared02.fact338 Shared03.fact612 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact565 : ¬(T1Space (sp33)) :=
  propLogic12 _ _ _ Shared03.fact929 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact566 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic12 _ _ _ Shared03.fact910 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact567 : ¬(T2Space (sp33)) :=
  propLogic12 _ _ _ Shared03.fact934 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact568 : TopologyByExample.DSpace (sp33) :=
  propLogic19 _ _ _ Shared03.fact916 Shared03.fact598 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact569 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic15 _ _ _ Shared03.fact617 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact570 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic15 _ _ _ Shared03.fact610 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact571 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic15 _ _ _ Shared03.fact578 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact572 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic15 _ _ _ Shared03.fact606 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact573 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic15 _ _ _ Shared03.fact579 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact574 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic15 _ _ _ Shared03.fact586 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact575 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic19 _ _ _ Shared03.fact896 Shared03.fact595 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact576 : ¬(CompactSpace (sp33)) :=
  propLogic12 _ _ _ Shared03.fact887 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact577 : LocallyCompactSpace (sp33) :=
  propLogic19 _ _ _ Shared03.fact895 Shared03.fact604 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact578 : PrespectralSpace (sp33) :=
  propLogic19 _ _ _ Shared03.fact891 Shared03.fact592 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact579 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic15 _ _ _ Shared03.fact587 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact580 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic12 _ _ _ Shared03.fact913 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact581 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic12 _ _ _ Shared03.fact909 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact582 : ¬(Finite (sp33)) :=
  propLogic12 _ _ _ Shared03.fact900 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact583 : ¬(Countable (sp33)) :=
  propLogic15 _ _ _ Shared03.fact596 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact584 : FirstCountableTopology (sp33) :=
  propLogic19 _ _ _ Shared03.fact902 Shared03.fact602 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact585 : SecondCountableTopology (sp33) :=
  propLogic19 _ _ _ Shared03.fact921 Shared03.fact607 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact586 : ¬(BaireSpace (sp33)) :=
  propLogic15 _ _ _ Shared03.fact585 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact587 : T0Space (sp33) :=
  propLogic19 _ _ _ Shared03.fact924 Shared03.fact614 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact588 : TopologyByExample.TDSpace (sp59) :=
  propLogic64 _ _ _ Shared01.fact232 Shared03.fact751 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact589 : ¬(T1Space (sp59)) :=
  propLogic21 _ _ _ Shared03.fact709 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact590 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact695 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact591 : ¬(T2Space (sp59)) :=
  propLogic21 _ _ _ Shared03.fact711 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact592 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact201 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact593 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact702 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact594 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact703 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact595 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic14 _ _ _ Shared01.fact205 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact596 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic14 _ _ _ Shared01.fact233 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact597 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic14 _ _ _ Shared01.fact211 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact598 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic14 _ _ _ Shared01.fact210 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact599 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic14 _ _ _ Shared01.fact222 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact600 : ¬(CompactSpace (sp59)) :=
  propLogic14 _ _ _ Shared01.fact217 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact601 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic14 _ _ _ Shared01.fact209 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact602 : ¬(PrespectralSpace (sp59)) :=
  propLogic14 _ _ _ Shared01.fact218 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact603 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic64 _ _ _ Shared01.fact214 Shared03.fact1109 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact604 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic14 _ _ _ Shared01.fact231 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact605 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic14 _ _ _ Shared01.fact236 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact606 : ¬(Finite (sp59)) :=
  propLogic14 _ _ _ Shared01.fact228 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact607 : ¬(Countable (sp59)) :=
  propLogic14 _ _ _ Shared01.fact225 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact608 : FirstCountableTopology (sp59) :=
  propLogic64 _ _ _ Shared01.fact230 Shared03.fact744 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact609 : SecondCountableTopology (sp59) :=
  propLogic64 _ _ _ Shared01.fact229 Shared03.fact1055 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact610 : ¬(BaireSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact675 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact611 : T0Space (sp59) :=
  propLogic64 _ _ _ Shared01.fact234 Shared03.fact241 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact612 : TopologyByExample.TDSpace (sp36) :=
  propLogic20 _ _ fact588 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition613 : Nonempty (sp59) := by
  have h1287 : Nonempty TopologyByExample.NatUpperSpace := condition33
  let : Nonempty TopologyByExample.NatUpperSpace := h1287
  have h1286 : Nonempty (sp59) := inferInstance
  exact h1286
private theorem fact614 : ¬(T1Space (sp36)) :=
  have _h1288 : Nonempty (sp59) := condition613
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact615 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h1291 : Nonempty (sp59) := condition613
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact616 : ¬(T2Space (sp36)) :=
  have _h1294 : Nonempty (sp59) := condition613
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact617 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic16 _ _ fact592 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact618 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic16 _ _ fact593 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact619 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic16 _ _ fact594 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact620 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic16 _ _ fact595 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact621 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic16 _ _ fact596 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact622 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic16 _ _ fact597 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact623 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic16 _ _ fact598 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact624 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic16 _ _ fact599 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact625 : CompactSpace (sp36) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact626 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic16 _ _ fact601 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact627 : ¬(PrespectralSpace (sp36)) :=
  propLogic16 _ _ fact602 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact628 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic20 _ _ fact603 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact629 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic16 _ _ fact604 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact630 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h1323 : Nonempty (sp59) := condition613
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact631 : ¬(Finite (sp36)) :=
  propLogic16 _ _ fact606 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact632 : ¬(Countable (sp36)) :=
  propLogic16 _ _ fact607 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact633 : FirstCountableTopology (sp36) :=
  propLogic20 _ _ fact608 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact634 : SecondCountableTopology (sp36) :=
  propLogic20 _ _ fact609 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact635 : ¬(BaireSpace (sp36)) :=
  propLogic16 _ _ fact610 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact636 : T0Space (sp36) :=
  propLogic20 _ _ fact611 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact637 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact638 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1340 : Nonempty TopologyByExample.KirchSpace := condition193
  propLogic2 _ _ fact191 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact639 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic65 _ _ _ fact637 fact638 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact640 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic29 _ _ _ fact157 fact639 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact641 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact158 fact640 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact642 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic26 _ _ _ fact156 fact182 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact643 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact642 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact644 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact643 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact645 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact644 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact646 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic10 _ _ _ fact168 fact643 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact647 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact648 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic120 _ _ _ _ fact647 fact156 fact182 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact649 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact648 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact650 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact643 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact651 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact649 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact652 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic121 _ _ _ fact191 fact638 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact653 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic29 _ _ _ fact196 fact652 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact654 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic35 _ _ _ fact187 fact647 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact655 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic12 _ _ _ Shared03.fact147 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact656 : ¬(T1Space (sp15)) :=
  propLogic12 _ _ _ Shared02.fact1035 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact657 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic12 _ _ _ Shared02.fact1025 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact658 : ¬(T2Space (sp15)) :=
  propLogic12 _ _ _ Shared02.fact1037 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact659 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic15 _ _ _ Shared02.fact681 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact660 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic15 _ _ _ fact659 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact661 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic15 _ _ _ Shared02.fact690 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact662 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic15 _ _ _ fact661 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact663 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic15 _ _ _ Shared02.fact687 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact664 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic15 _ _ _ fact663 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact665 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic12 _ _ _ Shared03.fact516 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact666 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic15 _ _ _ Shared02.fact685 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact667 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic15 _ _ _ fact666 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact668 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic15 _ _ _ Shared02.fact667 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact669 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic15 _ _ _ fact668 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact670 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic15 _ _ _ Shared02.fact669 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact671 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic15 _ _ _ fact670 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact672 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic19 _ _ _ Shared03.fact896 Shared02.fact679 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact673 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic19 _ _ _ Shared03.fact105 fact672 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact674 : ¬(CompactSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact887 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact675 : ¬(CompactSpace (sp15)) :=
  propLogic15 _ _ _ fact674 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact676 : LocallyCompactSpace (sp40) :=
  propLogic19 _ _ _ Shared03.fact895 Shared02.fact683 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact677 : LocallyCompactSpace (sp15) :=
  propLogic19 _ _ _ Shared03.fact104 fact676 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact678 : PrespectralSpace (sp40) :=
  propLogic19 _ _ _ Shared03.fact891 Shared02.fact676 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact679 : PrespectralSpace (sp15) :=
  propLogic19 _ _ _ Shared03.fact535 fact678 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact680 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic19 _ _ _ Shared02.fact321 Shared02.fact672 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact681 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic19 _ _ _ Shared02.fact995 fact680 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact682 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact913 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact683 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic15 _ _ _ fact682 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact684 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic12 _ _ _ Shared02.fact1041 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact685 : ¬(Finite (sp15)) :=
  propLogic12 _ _ _ Shared03.fact958 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact686 : Countable (sp40) :=
  propLogic19 _ _ _ Shared03.fact920 Shared02.fact680 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact687 : Countable (sp15) :=
  propLogic19 _ _ _ Shared03.fact113 fact686 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact688 : FirstCountableTopology (sp40) :=
  propLogic19 _ _ _ Shared03.fact902 Shared02.fact682 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact689 : FirstCountableTopology (sp15) :=
  propLogic19 _ _ _ Shared03.fact550 fact688 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact690 : SecondCountableTopology (sp40) :=
  propLogic19 _ _ _ Shared03.fact921 Shared02.fact686 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact691 : SecondCountableTopology (sp15) :=
  propLogic19 _ _ _ Shared03.fact549 fact690 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact692 : ¬(BaireSpace (sp40)) :=
  propLogic15 _ _ _ Shared02.fact668 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact693 : ¬(BaireSpace (sp15)) :=
  propLogic15 _ _ _ fact692 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact694 : T0Space (sp40) :=
  propLogic19 _ _ _ Shared03.fact924 Shared02.fact689 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact695 : T0Space (sp15) :=
  propLogic19 _ _ _ Shared03.fact153 fact694 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact696 : TopologyByExample.TDSpace (sp40) :=
  propLogic19 _ _ _ Shared02.fact338 Shared02.fact688 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact697 : ¬(T1Space (sp40)) :=
  propLogic12 _ _ _ Shared03.fact929 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact698 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact910 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact699 : ¬(T2Space (sp40)) :=
  propLogic12 _ _ _ Shared03.fact934 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact700 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic15 _ _ _ Shared02.fact664 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact701 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact909 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact702 : ¬(Finite (sp40)) :=
  propLogic12 _ _ _ Shared03.fact900 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact703 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic15 _ _ _ Shared01.fact1102 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact704 : ¬(T1Space (sp38)) :=
  propLogic12 _ _ _ Shared03.fact929 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact705 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic12 _ _ _ Shared03.fact910 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact706 : ¬(T2Space (sp38)) :=
  propLogic12 _ _ _ Shared03.fact934 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact707 : TopologyByExample.DSpace (sp38) :=
  propLogic19 _ _ _ Shared03.fact916 Shared01.fact1087 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact708 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic15 _ _ _ Shared01.fact1106 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact709 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic15 _ _ _ Shared01.fact1100 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact710 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic15 _ _ _ Shared01.fact1072 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact711 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic15 _ _ _ Shared01.fact1096 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact712 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic15 _ _ _ Shared01.fact1074 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact713 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic15 _ _ _ Shared01.fact1076 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact714 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic19 _ _ _ Shared03.fact896 Shared01.fact1084 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact715 : ¬(CompactSpace (sp38)) :=
  propLogic12 _ _ _ Shared03.fact887 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact716 : LocallyCompactSpace (sp38) :=
  propLogic19 _ _ _ Shared03.fact895 Shared01.fact1093 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact717 : PrespectralSpace (sp38) :=
  propLogic19 _ _ _ Shared03.fact891 Shared01.fact1082 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact718 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic19 _ _ _ Shared02.fact321 Shared01.fact1079 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact719 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic12 _ _ _ Shared03.fact913 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact720 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic12 _ _ _ Shared03.fact909 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact721 : ¬(Finite (sp38)) :=
  propLogic12 _ _ _ Shared03.fact900 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact722 : Countable (sp38) :=
  propLogic19 _ _ _ Shared03.fact920 Shared00.fact556 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact723 : FirstCountableTopology (sp38) :=
  propLogic19 _ _ _ Shared03.fact902 Shared01.fact1091 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact724 : SecondCountableTopology (sp38) :=
  propLogic19 _ _ _ Shared03.fact921 Shared01.fact1098 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact725 : ¬(BaireSpace (sp38)) :=
  propLogic15 _ _ _ Shared00.fact544 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact726 : T0Space (sp38) :=
  propLogic19 _ _ _ Shared03.fact924 Shared01.fact1104 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact727 : TopologyByExample.TDSpace (sp65) :=
  propLogic63 _ _ _ Shared02.fact338 Shared03.fact611 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact728 : ¬(T1Space (sp65)) :=
  propLogic58 _ _ _ Shared03.fact929 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact729 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic59 _ _ _ Shared02.fact709 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact730 : ¬(T2Space (sp65)) :=
  propLogic59 _ _ _ Shared02.fact720 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact731 : TopologyByExample.DSpace (sp65) :=
  propLogic63 _ _ _ Shared03.fact916 Shared03.fact597 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact732 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic59 _ _ _ Shared03.fact608 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact733 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic59 _ _ _ Shared03.fact609 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact734 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic59 _ _ _ Shared02.fact663 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact735 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic59 _ _ _ Shared02.fact684 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact736 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic59 _ _ _ Shared02.fact666 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact737 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic59 _ _ _ Shared02.fact665 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact738 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic63 _ _ _ Shared03.fact896 Shared03.fact594 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact739 : ¬(CompactSpace (sp65)) :=
  propLogic58 _ _ _ Shared03.fact887 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact740 : LocallyCompactSpace (sp65) :=
  propLogic63 _ _ _ Shared03.fact895 Shared03.fact593 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact741 : PrespectralSpace (sp65) :=
  propLogic63 _ _ _ Shared03.fact891 Shared03.fact591 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact742 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic63 _ _ _ Shared02.fact321 Shared01.fact16 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact743 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic58 _ _ _ Shared03.fact913 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact744 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic59 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact745 : ¬(Finite (sp65)) :=
  propLogic59 _ _ _ Shared02.fact706 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact746 : Countable (sp65) :=
  propLogic63 _ _ _ Shared03.fact920 Shared03.fact580 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact747 : FirstCountableTopology (sp65) :=
  propLogic63 _ _ _ Shared03.fact902 Shared03.fact601 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact748 : SecondCountableTopology (sp65) :=
  propLogic63 _ _ _ Shared03.fact921 Shared03.fact600 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact749 : ¬(BaireSpace (sp65)) :=
  propLogic59 _ _ _ Shared03.fact584 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact750 : T0Space (sp65) :=
  propLogic63 _ _ _ Shared03.fact924 Shared03.fact613 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact751 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic12 _ _ _ Shared03.fact147 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact752 : ¬(T1Space (sp28)) :=
  propLogic12 _ _ _ Shared02.fact1035 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact753 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic12 _ _ _ Shared02.fact1025 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact754 : ¬(T2Space (sp28)) :=
  propLogic12 _ _ _ Shared02.fact1037 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact755 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic15 _ _ _ Shared00.fact856 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact756 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic15 _ _ _ Shared00.fact891 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact757 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic15 _ _ _ Shared00.fact879 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact758 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic12 _ _ _ Shared03.fact516 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact759 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic19 _ _ _ Shared02.fact1029 Shared00.fact873 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact760 : TopologyByExample.BSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact890 Shared03.fact1033 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact761 : TopologyByExample.BSpace (sp28) :=
  propLogic19 _ _ _ Shared03.fact102 fact760 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact762 : TopologyByExample.CSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact915 Shared03.fact1037 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact763 : TopologyByExample.CSpace (sp28) :=
  propLogic19 _ _ _ Shared03.fact103 fact762 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact764 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic19 _ _ _ Shared03.fact105 Shared00.fact855 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact765 : ¬(CompactSpace (sp28)) :=
  propLogic15 _ _ _ Shared00.fact851 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact766 : LocallyCompactSpace (sp28) :=
  propLogic19 _ _ _ Shared03.fact104 Shared00.fact867 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact767 : PrespectralSpace (sp28) :=
  propLogic19 _ _ _ Shared03.fact535 Shared00.fact854 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact768 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic64 _ _ _ Shared02.fact321 Shared03.fact1109 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact769 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic19 _ _ _ Shared02.fact995 fact768 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact770 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic15 _ _ _ Shared00.fact868 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact771 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic12 _ _ _ Shared02.fact1041 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact772 : ¬(Finite (sp28)) :=
  propLogic12 _ _ _ Shared03.fact958 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact773 : Countable (sp57) :=
  propLogic64 _ _ _ Shared03.fact920 Shared03.fact197 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact774 : Countable (sp28) :=
  propLogic19 _ _ _ Shared03.fact113 fact773 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact775 : FirstCountableTopology (sp28) :=
  propLogic19 _ _ _ Shared03.fact550 Shared00.fact860 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact776 : SecondCountableTopology (sp28) :=
  propLogic19 _ _ _ Shared03.fact549 Shared00.fact876 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact777 : ¬(BaireSpace (sp28)) :=
  propLogic15 _ _ _ Shared00.fact850 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact778 : T0Space (sp28) :=
  propLogic19 _ _ _ Shared03.fact153 Shared00.fact880 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact779 : TopologyByExample.TDSpace (sp57) :=
  propLogic64 _ _ _ Shared02.fact338 Shared03.fact751 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact780 : AlexandrovDiscrete (sp57) :=
  propLogic64 _ _ _ Shared03.fact889 Shared03.fact189 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact781 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic16 _ _ fact703 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition782 : Nonempty (sp38) := by
  have h1626 : Nonempty TopologyByExample.KhalimskyLine := condition541
  let : Nonempty TopologyByExample.KhalimskyLine := h1626
  have h1625 : Nonempty (sp38) := inferInstance
  exact h1625
private theorem fact783 : ¬(T1Space (sp18)) :=
  have _h1627 : Nonempty (sp38) := condition782
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact784 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1630 : Nonempty (sp38) := condition782
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact785 : ¬(T2Space (sp18)) :=
  have _h1633 : Nonempty (sp38) := condition782
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact786 : TopologyByExample.DSpace (sp18) :=
  propLogic20 _ _ fact707 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact787 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic16 _ _ fact708 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact788 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic16 _ _ fact709 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact789 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic16 _ _ fact710 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact790 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic16 _ _ fact711 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact791 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic16 _ _ fact712 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact792 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic16 _ _ fact713 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact793 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic20 _ _ fact714 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact794 : CompactSpace (sp18) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact795 : LocallyCompactSpace (sp18) :=
  propLogic20 _ _ fact716 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact796 : PrespectralSpace (sp18) :=
  propLogic20 _ _ fact717 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact797 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic20 _ _ fact718 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact798 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic16 _ _ fact719 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact799 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1662 : Nonempty (sp38) := condition782
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact800 : ¬(Finite (sp18)) :=
  propLogic16 _ _ fact721 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact801 : Countable (sp18) :=
  propLogic20 _ _ fact722 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact802 : FirstCountableTopology (sp18) :=
  propLogic20 _ _ fact723 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact803 : SecondCountableTopology (sp18) :=
  propLogic20 _ _ fact724 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact804 : ¬(BaireSpace (sp18)) :=
  propLogic16 _ _ fact725 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact805 : T0Space (sp18) :=
  propLogic20 _ _ fact726 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact806 : TopologyByExample.TDSpace (sp44) :=
  propLogic20 _ _ fact727 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition807 : Nonempty (sp65) := by
  have h1680 : Nonempty TopologyByExample.KhalimskyLine := condition541
  let : Nonempty TopologyByExample.KhalimskyLine := h1680
  have h1679 : Nonempty (sp65) := inferInstance
  exact h1679
private theorem fact808 : ¬(T1Space (sp44)) :=
  have _h1681 : Nonempty (sp65) := condition807
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact809 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1684 : Nonempty (sp65) := condition807
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact810 : ¬(T2Space (sp44)) :=
  have _h1687 : Nonempty (sp65) := condition807
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact811 : TopologyByExample.DSpace (sp44) :=
  propLogic20 _ _ fact731 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact812 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic16 _ _ fact732 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact813 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic16 _ _ fact733 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact814 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic16 _ _ fact734 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact815 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic16 _ _ fact735 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact816 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic16 _ _ fact736 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact817 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic16 _ _ fact737 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact818 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic20 _ _ fact738 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact819 : CompactSpace (sp44) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact820 : LocallyCompactSpace (sp44) :=
  propLogic20 _ _ fact740 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact821 : PrespectralSpace (sp44) :=
  propLogic20 _ _ fact741 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact822 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic20 _ _ fact742 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact823 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic16 _ _ fact743 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact824 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1716 : Nonempty (sp65) := condition807
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact825 : ¬(Finite (sp44)) :=
  propLogic16 _ _ fact745 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact826 : Countable (sp44) :=
  propLogic20 _ _ fact746 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact827 : FirstCountableTopology (sp44) :=
  propLogic20 _ _ fact747 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact828 : SecondCountableTopology (sp44) :=
  propLogic20 _ _ fact748 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact829 : ¬(BaireSpace (sp44)) :=
  propLogic16 _ _ fact749 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact830 : T0Space (sp44) :=
  propLogic20 _ _ fact750 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact831 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic16 _ _ fact751 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition832 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1734 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1734
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition833 : Nonempty (sp28) := by
  have h1735 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  let : Nonempty TopologyByExample.NatTopScottSpace := h1735
  have h1733 : Nonempty (sp28) := inferInstance
  exact h1733
private theorem fact834 : ¬(T1Space (sp9)) :=
  have _h1736 : Nonempty (sp28) := condition833
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact835 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h1739 : Nonempty (sp28) := condition833
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact836 : ¬(T2Space (sp9)) :=
  have _h1742 : Nonempty (sp28) := condition833
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact837 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic16 _ _ fact755 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact838 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic16 _ _ fact756 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact839 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic16 _ _ fact757 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact840 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic16 _ _ fact758 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact841 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic20 _ _ fact759 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact842 : TopologyByExample.BSpace (sp9) :=
  propLogic20 _ _ fact761 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact843 : TopologyByExample.CSpace (sp9) :=
  propLogic20 _ _ fact763 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact844 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic20 _ _ fact764 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact845 : CompactSpace (sp9) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact846 : LocallyCompactSpace (sp9) :=
  propLogic20 _ _ fact766 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact847 : PrespectralSpace (sp9) :=
  propLogic20 _ _ fact767 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact848 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic20 _ _ fact769 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact849 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic16 _ _ fact770 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact850 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1771 : Nonempty (sp28) := condition833
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact851 : ¬(Finite (sp9)) :=
  propLogic16 _ _ fact772 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact852 : Countable (sp9) :=
  propLogic20 _ _ fact774 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact853 : FirstCountableTopology (sp9) :=
  propLogic20 _ _ fact775 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact854 : SecondCountableTopology (sp9) :=
  propLogic20 _ _ fact776 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact855 : ¬(BaireSpace (sp9)) :=
  propLogic16 _ _ fact777 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact856 : T0Space (sp9) :=
  propLogic20 _ _ fact778 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact857 : TopologyByExample.TDSpace (sp31) :=
  propLogic20 _ _ fact779 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition858 : Nonempty (sp57) := by
  have h1789 : Nonempty TopologyByExample.KhalimskyLine := condition541
  let : Nonempty TopologyByExample.KhalimskyLine := h1789
  have h1788 : Nonempty (sp57) := inferInstance
  exact h1788
private theorem fact859 : ¬(T1Space (sp31)) :=
  have _h1790 : Nonempty (sp57) := condition858
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact860 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h1793 : Nonempty (sp57) := condition858
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact861 : ¬(T2Space (sp31)) :=
  have _h1796 : Nonempty (sp57) := condition858
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact862 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic16 _ _ Shared00.fact856 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact863 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic16 _ _ Shared00.fact891 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact864 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic16 _ _ Shared00.fact879 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact865 : AlexandrovDiscrete (sp31) :=
  propLogic20 _ _ fact780 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact866 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic20 _ _ Shared00.fact873 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact867 : TopologyByExample.BSpace (sp31) :=
  propLogic20 _ _ fact760 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact868 : TopologyByExample.CSpace (sp31) :=
  propLogic20 _ _ fact762 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact869 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic20 _ _ Shared00.fact855 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact870 : CompactSpace (sp31) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact871 : LocallyCompactSpace (sp31) :=
  propLogic20 _ _ Shared00.fact867 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact872 : PrespectralSpace (sp31) :=
  propLogic20 _ _ Shared00.fact854 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact873 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic20 _ _ fact768 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact874 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic16 _ _ Shared00.fact868 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact875 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h1825 : Nonempty (sp57) := condition858
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact876 : ¬(Finite (sp31)) :=
  propLogic16 _ _ Shared00.fact858 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact877 : Countable (sp31) :=
  propLogic20 _ _ fact773 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact878 : FirstCountableTopology (sp31) :=
  propLogic20 _ _ Shared00.fact860 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact879 : SecondCountableTopology (sp31) :=
  propLogic20 _ _ Shared00.fact876 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact880 : ¬(BaireSpace (sp31)) :=
  propLogic16 _ _ Shared00.fact850 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact881 : T0Space (sp31) :=
  propLogic20 _ _ Shared00.fact880 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact882 : TopologyByExample.TDSpace (sp5) :=
  propLogic20 _ _ fact31 («conditional_rule.closed-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition883 : Nonempty (sp67) := by
  have h1843 : Nonempty (sp67) := inferInstance
  exact h1843
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition884 : Nonempty (sp23) := by
  have h1844 : Nonempty (sp67) := condition883
  let : Nonempty (sp67) := h1844
  have h1842 : Nonempty (sp23) := inferInstance
  exact h1842
private theorem fact885 : ¬(T1Space (sp5)) :=
  have _h1845 : Nonempty (sp23) := condition884
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact886 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1848 : Nonempty (sp23) := condition884
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact887 : ¬(T2Space (sp5)) :=
  have _h1851 : Nonempty (sp23) := condition884
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact888 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic16 _ _ fact41 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact889 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic16 _ _ fact43 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact890 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic16 _ _ fact45 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact891 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic13 _ _ fact48 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact892 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic25 _ _ _ fact50 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact893 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic16 _ _ fact61 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact894 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic16 _ _ fact63 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact895 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic20 _ _ fact71 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact896 : ¬(CompactSpace (sp5)) :=
  propLogic16 _ _ fact73 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact897 : LocallyCompactSpace (sp5) :=
  propLogic20 _ _ fact75 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact898 : ¬(PrespectralSpace (sp5)) :=
  propLogic16 _ _ fact76 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact899 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic16 _ _ fact78 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact900 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic16 _ _ fact83 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact901 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1880 : Nonempty (sp23) := condition884
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact902 : ¬(Finite (sp5)) :=
  propLogic16 _ _ fact87 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact903 : ¬(Countable (sp5)) :=
  propLogic16 _ _ fact92 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact904 : ¬(FirstCountableTopology (sp5)) :=
  propLogic16 _ _ fact97 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact905 : ¬(SecondCountableTopology (sp5)) :=
  propLogic16 _ _ fact100 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact906 : BaireSpace (sp5) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact907 : T0Space (sp5) :=
  propLogic20 _ _ fact106 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact908 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic16 _ _ fact107 («conditional_rule.closed-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition909 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1898 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1898
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition910 : Nonempty (sp20) := by
  have h1899 : Nonempty TopologyByExample.SpecRealSpace := condition909
  let : Nonempty TopologyByExample.SpecRealSpace := h1899
  have h1897 : Nonempty (sp20) := inferInstance
  exact h1897
private theorem fact911 : ¬(T1Space (sp4)) :=
  have _h1900 : Nonempty (sp20) := condition910
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp20)))
private theorem fact912 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1903 : Nonempty (sp20) := condition910
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp20)))
private theorem fact913 : ¬(T2Space (sp4)) :=
  have _h1906 : Nonempty (sp20) := condition910
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp20)))
private theorem fact914 : TopologyByExample.DSpace (sp4) :=
  propLogic20 _ _ fact115 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact915 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic16 _ _ fact117 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact916 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic16 _ _ fact119 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact917 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic13 _ _ fact121 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact918 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic25 _ _ _ fact123 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact919 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic16 _ _ fact125 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact920 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic16 _ _ fact127 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact921 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic20 _ _ fact129 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact922 : ¬(CompactSpace (sp4)) :=
  propLogic16 _ _ fact131 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact923 : LocallyCompactSpace (sp4) :=
  propLogic20 _ _ fact133 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact924 : ¬(PrespectralSpace (sp4)) :=
  propLogic16 _ _ fact135 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact925 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic16 _ _ fact137 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact926 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic16 _ _ fact139 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact927 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1935 : Nonempty (sp20) := condition910
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact928 : ¬(Finite (sp4)) :=
  propLogic16 _ _ fact143 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact929 : ¬(Countable (sp4)) :=
  propLogic16 _ _ fact145 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact930 : ¬(FirstCountableTopology (sp4)) :=
  propLogic16 _ _ fact147 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact931 : ¬(SecondCountableTopology (sp4)) :=
  propLogic16 _ _ fact149 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact932 : BaireSpace (sp4) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact933 : T0Space (sp4) :=
  propLogic20 _ _ fact153 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact934 : ¬(TopologyByExample.TDSpace (sp52)) :=
  have _h1950 : Nonempty (sp68) := condition32
  have _h1951 : Nonempty TopologyByExample.SpecRealSpace := condition909
  propLogic21 _ _ _ Shared03.fact705 («conditional_rule.product-t-d» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact935 : ¬(T1Space (sp52)) :=
  have _h1954 : Nonempty (sp68) := condition32
  have _h1955 : Nonempty TopologyByExample.SpecRealSpace := condition909
  propLogic21 _ _ _ Shared02.fact718 («conditional_rule.product-t1» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact936 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1958 : Nonempty (sp68) := condition32
  have _h1959 : Nonempty TopologyByExample.SpecRealSpace := condition909
  propLogic50 _ _ _ Shared01.fact258 («conditional_rule.product-kc-space-factors» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact937 : ¬(T2Space (sp52)) :=
  have _h1962 : Nonempty (sp68) := condition32
  have _h1963 : Nonempty TopologyByExample.SpecRealSpace := condition909
  propLogic14 _ _ _ Shared01.fact262 («conditional_rule.product-t2» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact938 : TopologyByExample.DSpace (sp52) :=
  propLogic18 _ _ _ Shared01.fact255 Shared02.fact702 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact939 : TopologyByExample.SoberSpace (sp52) :=
  propLogic18 _ _ _ Shared01.fact260 Shared02.fact621 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact940 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic3 _ _ fact939 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp52)))
private theorem fact941 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h1972 : Nonempty (sp68) := condition32
  have _h1973 : Nonempty TopologyByExample.SpecRealSpace := condition909
  propLogic14 _ _ _ Shared01.fact239 («conditional_rule.product-alexandrov» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact942 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h1976 : Nonempty (sp68) := condition32
  have _h1977 : Nonempty TopologyByExample.SpecRealSpace := condition909
  propLogic24 _ _ _ _ _ Shared01.fact259 («conditional_rule.product-scott-transfers» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact943 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h1980 : Nonempty (sp68) := condition32
  have _h1981 : Nonempty TopologyByExample.SpecRealSpace := condition909
  propLogic14 _ _ _ Shared01.fact238 («conditional_rule.product-b-space» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact944 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h1984 : Nonempty (sp68) := condition32
  have _h1985 : Nonempty TopologyByExample.SpecRealSpace := condition909
  propLogic14 _ _ _ Shared01.fact244 («conditional_rule.product-c-space» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact945 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic18 _ _ _ Shared01.fact252 Shared03.fact687 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact946 : ¬(CompactSpace (sp52)) :=
  have _h1990 : Nonempty (sp68) := condition32
  have _h1991 : Nonempty TopologyByExample.SpecRealSpace := condition909
  propLogic14 _ _ _ Shared01.fact248 («conditional_rule.product-compact» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact947 : LocallyCompactSpace (sp52) :=
  propLogic18 _ _ _ Shared01.fact251 Shared03.fact686 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact948 : ¬(PrespectralSpace (sp52)) :=
  have _h1996 : Nonempty (sp68) := condition32
  have _h1997 : Nonempty TopologyByExample.SpecRealSpace := condition909
  propLogic14 _ _ _ Shared01.fact237 («conditional_rule.product-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact949 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h2000 : Nonempty (sp68) := condition32
  have _h2001 : Nonempty TopologyByExample.SpecRealSpace := condition909
  propLogic60 _ _ _ _ _ Shared01.fact245 («conditional_rule.product-coherent-transfers» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact950 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h2004 : Nonempty (sp68) := condition32
  have _h2005 : Nonempty TopologyByExample.SpecRealSpace := condition909
  propLogic14 _ _ _ Shared01.fact256 («conditional_rule.product-noetherian» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact951 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2008 : Nonempty (sp68) := condition32
  have _h2009 : Nonempty TopologyByExample.SpecRealSpace := condition909
  propLogic14 _ _ _ Shared01.fact263 («conditional_rule.product-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact952 : ¬(Finite (sp52)) :=
  have _h2012 : Nonempty (sp68) := condition32
  have _h2013 : Nonempty TopologyByExample.SpecRealSpace := condition909
  propLogic14 _ _ _ Shared01.fact257 («conditional_rule.product-finite» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact953 : ¬(Countable (sp52)) :=
  have _h2016 : Nonempty (sp68) := condition32
  have _h2017 : Nonempty TopologyByExample.SpecRealSpace := condition909
  propLogic14 _ _ _ Shared01.fact254 («conditional_rule.product-countable» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact954 : ¬(FirstCountableTopology (sp52)) :=
  have _h2020 : Nonempty (sp68) := condition32
  propLogic22 _ _ Shared03.fact668 («conditional_rule.product-first-countable-second-factor» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact955 : ¬(SecondCountableTopology (sp52)) :=
  have _h2023 : Nonempty (sp68) := condition32
  propLogic22 _ _ Shared03.fact700 («conditional_rule.product-second-countable-second-factor» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact956 : BaireSpace (sp52) :=
  have _h2026 : Nonempty (sp68) := condition32
  have _h2027 : Nonempty TopologyByExample.SpecRealSpace := condition909
  propLogic51 _ _ _ _ _ _ _ Shared01.fact241 Shared03.fact686 Shared02.fact622 («conditional_rule.product-baire-transfers» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact957 : T0Space (sp52) :=
  propLogic18 _ _ _ Shared01.fact261 Shared03.fact707 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact958 : TopologyByExample.TDSpace (sp45) :=
  propLogic18 _ _ _ fact29 Shared03.fact509 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition959 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h2035 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h2035
private theorem fact960 : ¬(T1Space (sp45)) :=
  have _h2034 : Nonempty (sp67) := condition883
  have _h2036 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic21 _ _ _ Shared01.fact566 («conditional_rule.product-t1» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact961 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h2039 : Nonempty (sp67) := condition883
  have _h2040 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic88 _ _ _ Shared00.fact310 («conditional_rule.product-kc-space-factors» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact962 : ¬(T2Space (sp45)) :=
  have _h2043 : Nonempty (sp67) := condition883
  have _h2044 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic21 _ _ _ Shared00.fact317 («conditional_rule.product-t2» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact963 : TopologyByExample.DSpace (sp67) :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp67)))
private theorem fact964 : TopologyByExample.DSpace (sp45) :=
  propLogic18 _ _ _ fact963 Shared03.fact490 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact965 : TopologyByExample.SoberSpace (sp67) :=
  propLogic43 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact966 : TopologyByExample.SoberSpace (sp45) :=
  propLogic18 _ _ _ fact965 Shared03.fact491 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact967 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic3 _ _ fact966 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp45)))
private theorem fact968 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h2057 : Nonempty (sp67) := condition883
  have _h2058 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ fact47 («conditional_rule.product-alexandrov» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact969 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h2061 : Nonempty (sp67) := condition883
  have _h2062 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic24 _ _ _ _ _ fact49 («conditional_rule.product-scott-transfers» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact970 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h2065 : Nonempty (sp67) := condition883
  have _h2066 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ fact60 («conditional_rule.product-b-space» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact971 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h2069 : Nonempty (sp67) := condition883
  have _h2070 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ fact62 («conditional_rule.product-c-space» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact972 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic18 _ _ _ fact69 Shared03.fact949 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact973 : CompactSpace (sp45) :=
  propLogic18 _ _ _ fact66 Shared03.fact497 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact974 : LocallyCompactSpace (sp45) :=
  propLogic18 _ _ _ fact68 Shared03.fact487 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact975 : ¬(PrespectralSpace (sp45)) :=
  have _h2079 : Nonempty (sp67) := condition883
  have _h2080 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ fact59 («conditional_rule.product-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact976 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  have _h2083 : Nonempty (sp67) := condition883
  have _h2084 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic72 _ _ _ _ _ Shared03.fact495 («conditional_rule.product-coherent-transfers» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact977 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h2087 : Nonempty (sp67) := condition883
  have _h2088 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ fact82 («conditional_rule.product-noetherian» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact978 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2091 : Nonempty (sp67) := condition883
  have _h2092 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ fact58 («conditional_rule.product-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact979 : ¬(Finite (sp45)) :=
  have _h2095 : Nonempty (sp67) := condition883
  have _h2096 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ fact86 («conditional_rule.product-finite» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact980 : ¬(Countable (sp45)) :=
  have _h2099 : Nonempty (sp67) := condition883
  have _h2100 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ fact91 («conditional_rule.product-countable» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact981 : ¬(FirstCountableTopology (sp45)) :=
  have _h2103 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic22 _ _ fact96 («conditional_rule.product-first-countable-first-factor» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact982 : ¬(SecondCountableTopology (sp45)) :=
  have _h2106 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic22 _ _ fact99 («conditional_rule.product-second-countable-first-factor» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact983 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic18 _ _ _ fact26 fact64 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
private theorem fact984 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic18 _ _ _ fact983 fact64 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact985 : BaireSpace (sp67) :=
  propLogic39 _ _ fact984 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact986 : BaireSpace (sp45) :=
  have _h2115 : Nonempty (sp67) := condition883
  have _h2116 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic51 _ _ _ _ _ _ _ fact985 Shared03.fact487 Shared03.fact492 («conditional_rule.product-baire-transfers» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact987 : T0Space (sp45) :=
  propLogic18 _ _ _ fact104 Shared03.fact508 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact988 : TopologyByExample.TDSpace (sp56) :=
  propLogic20 _ _ fact29 («conditional_rule.open-extension-t-d» (X := (sp67)))
private theorem fact989 : ¬(T1Space (sp56)) :=
  have _h2123 : Nonempty (sp67) := condition883
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact990 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2126 : Nonempty (sp67) := condition883
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact991 : ¬(T2Space (sp56)) :=
  have _h2129 : Nonempty (sp67) := condition883
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact992 : TopologyByExample.DSpace (sp56) :=
  propLogic20 _ _ fact963 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact993 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic45 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact994 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic20 _ _ fact993 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact995 : TopologyByExample.SoberSpace (sp56) :=
  propLogic20 _ _ fact965 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact996 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic16 _ _ fact47 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact997 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic16 _ _ fact49 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact998 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic16 _ _ fact60 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact999 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic16 _ _ fact62 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact1000 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic20 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact1001 : CompactSpace (sp56) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact1002 : LocallyCompactSpace (sp56) :=
  propLogic20 _ _ fact68 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact1003 : ¬(PrespectralSpace (sp56)) :=
  propLogic16 _ _ fact59 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact1004 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic40 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact1005 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic20 _ _ fact1004 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact1006 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic16 _ _ fact82 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact1007 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2162 : Nonempty (sp67) := condition883
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1008 : ¬(Finite (sp56)) :=
  propLogic16 _ _ fact86 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact1009 : ¬(Countable (sp56)) :=
  propLogic16 _ _ fact91 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact1010 : ¬(FirstCountableTopology (sp56)) :=
  propLogic16 _ _ fact96 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact1011 : ¬(SecondCountableTopology (sp56)) :=
  propLogic16 _ _ fact99 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact1012 : BaireSpace (sp56) :=
  propLogic20 _ _ fact985 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact1013 : T0Space (sp56) :=
  propLogic20 _ _ fact104 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact1014 : T2Space (sp67) :=
  propLogic107 _ _ _ fact26 fact64 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact1015 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic16 _ _ fact198 («conditional_rule.closed-extension-t-d» (X := (sp27)))
private theorem fact1016 : ¬(T1Space (sp7)) :=
  have _h2181 : Nonempty (sp27) := condition272
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp27)))
private theorem fact1017 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2184 : Nonempty (sp27) := condition272
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp27)))
private theorem fact1018 : ¬(T2Space (sp7)) :=
  have _h2187 : Nonempty (sp27) := condition272
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp27)))
private theorem fact1019 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic16 _ _ fact202 («conditional_rule.closed-extension-d-space» (X := (sp27)))
private theorem fact1020 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic16 _ _ fact203 («conditional_rule.closed-extension-well-filtered» (X := (sp27)))
private theorem fact1021 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic16 _ _ fact204 («conditional_rule.closed-extension-sober» (X := (sp27)))
private theorem fact1022 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic13 _ _ fact205 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp27)))
private theorem fact1023 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic25 _ _ _ fact206 («conditional_rule.closed-extension-scott» (X := (sp27)))
private theorem fact1024 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic16 _ _ fact207 («conditional_rule.closed-extension-b-space» (X := (sp27)))
private theorem fact1025 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic16 _ _ fact208 («conditional_rule.closed-extension-c-space» (X := (sp27)))
private theorem fact1026 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic20 _ _ fact209 («conditional_rule.closed-extension-core-compact» (X := (sp27)))
private theorem fact1027 : ¬(CompactSpace (sp7)) :=
  propLogic16 _ _ fact210 («conditional_rule.closed-extension-compact» (X := (sp27)))
private theorem fact1028 : LocallyCompactSpace (sp7) :=
  propLogic20 _ _ fact211 («conditional_rule.closed-extension-locally-compact» (X := (sp27)))
private theorem fact1029 : ¬(PrespectralSpace (sp7)) :=
  propLogic16 _ _ fact212 («conditional_rule.closed-extension-compact-open-basis» (X := (sp27)))
private theorem fact1030 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic16 _ _ fact213 («conditional_rule.closed-extension-coherent» (X := (sp27)))
private theorem fact1031 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic16 _ _ fact214 («conditional_rule.closed-extension-noetherian» (X := (sp27)))
private theorem fact1032 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2216 : Nonempty (sp27) := condition272
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact1033 : ¬(Finite (sp7)) :=
  propLogic16 _ _ fact216 («conditional_rule.closed-extension-finite» (X := (sp27)))
private theorem fact1034 : ¬(Countable (sp7)) :=
  propLogic16 _ _ fact217 («conditional_rule.closed-extension-countable» (X := (sp27)))
private theorem fact1035 : FirstCountableTopology (sp7) :=
  propLogic20 _ _ fact218 («conditional_rule.closed-extension-first-countable» (X := (sp27)))
private theorem fact1036 : ¬(SecondCountableTopology (sp7)) :=
  propLogic16 _ _ fact219 («conditional_rule.closed-extension-second-countable» (X := (sp27)))
private theorem fact1037 : BaireSpace (sp7) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp27)))
private theorem fact1038 : T0Space (sp7) :=
  propLogic20 _ _ fact221 («conditional_rule.closed-extension-t0» (X := (sp27)))
private theorem fact1039 : TopologyByExample.TDSpace (sp17) :=
  propLogic20 _ _ fact246 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1040 : Nonempty (sp39) := by
  have h2234 : Nonempty TopologyByExample.LongRay := condition271
  let : Nonempty TopologyByExample.LongRay := h2234
  have h2233 : Nonempty (sp39) := inferInstance
  exact h2233
private theorem fact1041 : ¬(T1Space (sp17)) :=
  have _h2235 : Nonempty (sp39) := condition1040
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1042 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2238 : Nonempty (sp39) := condition1040
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1043 : ¬(T2Space (sp17)) :=
  have _h2241 : Nonempty (sp39) := condition1040
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1044 : TopologyByExample.DSpace (sp17) :=
  propLogic20 _ _ fact250 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1045 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic16 _ _ fact251 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1046 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic16 _ _ fact252 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1047 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic13 _ _ fact253 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1048 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic25 _ _ _ fact254 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1049 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic16 _ _ fact255 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1050 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic16 _ _ fact256 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1051 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic20 _ _ fact257 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1052 : ¬(CompactSpace (sp17)) :=
  propLogic16 _ _ fact258 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1053 : LocallyCompactSpace (sp17) :=
  propLogic20 _ _ fact259 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1054 : ¬(PrespectralSpace (sp17)) :=
  propLogic16 _ _ fact260 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1055 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic16 _ _ fact261 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1056 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic16 _ _ fact262 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1057 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2270 : Nonempty (sp39) := condition1040
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1058 : ¬(Finite (sp17)) :=
  propLogic16 _ _ fact264 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1059 : ¬(Countable (sp17)) :=
  propLogic16 _ _ fact265 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1060 : FirstCountableTopology (sp17) :=
  propLogic20 _ _ fact266 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1061 : ¬(SecondCountableTopology (sp17)) :=
  propLogic16 _ _ fact267 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1062 : BaireSpace (sp17) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1063 : T0Space (sp17) :=
  propLogic20 _ _ fact269 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1064 : TopologyByExample.TDSpace (sp53) :=
  propLogic18 _ _ _ Shared02.fact362 Shared03.fact509 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1065 : ¬(T1Space (sp53)) :=
  have _h2287 : Nonempty TopologyByExample.LongRay := condition271
  have _h2288 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic21 _ _ _ Shared01.fact566 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1066 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h2291 : Nonempty TopologyByExample.LongRay := condition271
  have _h2292 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic88 _ _ _ Shared00.fact310 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1067 : ¬(T2Space (sp53)) :=
  have _h2295 : Nonempty TopologyByExample.LongRay := condition271
  have _h2296 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic21 _ _ _ Shared00.fact317 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1068 : TopologyByExample.DSpace (sp53) :=
  propLogic18 _ _ _ Shared02.fact371 Shared03.fact490 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1069 : TopologyByExample.SoberSpace (sp53) :=
  propLogic18 _ _ _ Shared02.fact377 Shared03.fact491 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1070 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic3 _ _ fact1069 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp53)))
private theorem fact1071 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h2305 : Nonempty TopologyByExample.LongRay := condition271
  have _h2306 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ Shared02.fact349 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1072 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h2309 : Nonempty TopologyByExample.LongRay := condition271
  have _h2310 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic24 _ _ _ _ _ Shared02.fact375 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1073 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h2313 : Nonempty TopologyByExample.LongRay := condition271
  have _h2314 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ Shared02.fact356 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1074 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h2317 : Nonempty TopologyByExample.LongRay := condition271
  have _h2318 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ Shared02.fact363 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1075 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic18 _ _ _ Shared02.fact367 Shared03.fact949 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1076 : ¬(CompactSpace (sp53)) :=
  have _h2323 : Nonempty TopologyByExample.LongRay := condition271
  have _h2324 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ Shared02.fact365 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1077 : LocallyCompactSpace (sp53) :=
  propLogic18 _ _ _ Shared02.fact366 Shared03.fact487 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1078 : ¬(PrespectralSpace (sp53)) :=
  have _h2329 : Nonempty TopologyByExample.LongRay := condition271
  have _h2330 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ Shared02.fact355 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1079 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h2333 : Nonempty TopologyByExample.LongRay := condition271
  have _h2334 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic72 _ _ _ _ _ Shared03.fact495 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1080 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h2337 : Nonempty TopologyByExample.LongRay := condition271
  have _h2338 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ Shared02.fact374 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1081 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h2341 : Nonempty TopologyByExample.LongRay := condition271
  have _h2342 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ Shared02.fact354 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1082 : ¬(Finite (sp53)) :=
  have _h2345 : Nonempty TopologyByExample.LongRay := condition271
  have _h2346 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ Shared02.fact372 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1083 : ¬(Countable (sp53)) :=
  have _h2349 : Nonempty TopologyByExample.LongRay := condition271
  have _h2350 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic14 _ _ _ Shared02.fact370 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1084 : FirstCountableTopology (sp53) :=
  propLogic18 _ _ _ Shared02.fact373 Shared03.fact502 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1085 : ¬(SecondCountableTopology (sp53)) :=
  have _h2355 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic22 _ _ Shared02.fact376 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1086 : BaireSpace (sp53) :=
  have _h2358 : Nonempty TopologyByExample.LongRay := condition271
  have _h2359 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition959
  propLogic51 _ _ _ _ _ _ _ Shared02.fact361 Shared03.fact487 Shared03.fact492 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1087 : T0Space (sp53) :=
  propLogic18 _ _ _ Shared02.fact378 Shared03.fact508 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1088 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic46 _ _ fact270 («conditional_rule.closed-extension-t-d» (X := (sp8)))
private theorem fact1089 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic46 _ _ fact276 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1090 : ¬(T1Space (sp0)) :=
  propLogic2 _ _ fact1089 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp0)))
private theorem fact1091 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic46 _ _ fact287 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1092 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic2 _ _ fact1091 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1093 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp8)))
private theorem fact1094 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  have _h2378 : Nonempty (sp27) := condition272
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp27)))
private theorem fact1095 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic22 _ _ fact1094 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp8)))
private theorem fact1096 : ¬(T2Space (sp0)) :=
  propLogic33 _ _ _ fact1093 fact1095 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1097 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic46 _ _ fact277 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1098 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic46 _ _ fact278 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1099 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic22 _ _ fact279 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1100 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic98 _ _ _ fact280 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1101 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic46 _ _ fact281 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1102 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic46 _ _ fact282 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1103 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic42 _ _ fact283 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1104 : CompactSpace (sp0) :=
  propLogic42 _ _ fact284 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1105 : LocallyCompactSpace (sp0) :=
  propLogic42 _ _ fact285 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1106 : ¬(PrespectralSpace (sp0)) :=
  propLogic46 _ _ fact286 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1107 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic46 _ _ fact288 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1108 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic33 _ _ _ fact1105 fact1106 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp0)))
private theorem fact1109 : ¬(Finite (sp0)) :=
  propLogic46 _ _ fact290 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1110 : ¬(Countable (sp0)) :=
  propLogic46 _ _ fact291 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1111 : FirstCountableTopology (sp0) :=
  propLogic42 _ _ fact292 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1112 : ¬(SecondCountableTopology (sp0)) :=
  propLogic46 _ _ fact293 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1113 : BaireSpace (sp0) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1114 : T0Space (sp0) :=
  propLogic42 _ _ fact295 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1115 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic16 _ _ fact296 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1116 : ¬(T1Space (sp35)) :=
  have _h2421 : Nonempty (sp61) := condition393
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1117 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h2424 : Nonempty (sp61) := condition393
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1118 : ¬(T2Space (sp35)) :=
  have _h2427 : Nonempty (sp61) := condition393
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1119 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic16 _ _ fact300 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1120 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic16 _ _ fact301 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1121 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic16 _ _ fact302 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1122 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic13 _ _ fact303 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1123 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic25 _ _ _ fact304 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1124 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic16 _ _ fact305 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1125 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic16 _ _ fact306 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1126 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic20 _ _ fact307 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1127 : ¬(CompactSpace (sp35)) :=
  propLogic16 _ _ fact308 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1128 : LocallyCompactSpace (sp35) :=
  propLogic20 _ _ fact309 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1129 : ¬(PrespectralSpace (sp35)) :=
  propLogic16 _ _ fact310 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1130 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic20 _ _ fact311 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1131 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic16 _ _ fact312 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1132 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h2456 : Nonempty (sp61) := condition393
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1133 : ¬(Finite (sp35)) :=
  propLogic16 _ _ fact314 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1134 : ¬(Countable (sp35)) :=
  propLogic16 _ _ fact315 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1135 : FirstCountableTopology (sp35) :=
  propLogic20 _ _ fact316 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1136 : ¬(SecondCountableTopology (sp35)) :=
  propLogic16 _ _ fact317 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1137 : BaireSpace (sp35) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1138 : T0Space (sp35) :=
  propLogic20 _ _ fact319 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1139 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic16 _ _ fact320 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1140 : Nonempty (sp42) := by
  have h2474 : Nonempty TopologyByExample.LongRay := condition271
  let : Nonempty TopologyByExample.LongRay := h2474
  have h2473 : Nonempty (sp42) := inferInstance
  exact h2473
private theorem fact1141 : ¬(T1Space (sp21)) :=
  have _h2475 : Nonempty (sp42) := condition1140
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1142 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h2478 : Nonempty (sp42) := condition1140
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1143 : ¬(T2Space (sp21)) :=
  have _h2481 : Nonempty (sp42) := condition1140
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1144 : TopologyByExample.DSpace (sp21) :=
  propLogic20 _ _ fact324 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1145 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic16 _ _ fact325 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1146 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic16 _ _ fact326 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1147 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic13 _ _ fact327 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1148 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic25 _ _ _ fact328 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1149 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic16 _ _ fact329 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1150 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic16 _ _ fact330 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1151 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic20 _ _ fact331 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1152 : ¬(CompactSpace (sp21)) :=
  propLogic16 _ _ fact332 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1153 : LocallyCompactSpace (sp21) :=
  propLogic20 _ _ fact333 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1154 : ¬(PrespectralSpace (sp21)) :=
  propLogic16 _ _ fact334 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1155 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic20 _ _ fact335 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1156 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic16 _ _ fact336 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1157 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2510 : Nonempty (sp42) := condition1140
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1158 : ¬(Finite (sp21)) :=
  propLogic16 _ _ fact338 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1159 : ¬(Countable (sp21)) :=
  propLogic16 _ _ fact339 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1160 : FirstCountableTopology (sp21) :=
  propLogic20 _ _ fact340 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1161 : ¬(SecondCountableTopology (sp21)) :=
  propLogic16 _ _ fact341 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1162 : BaireSpace (sp21) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1163 : T0Space (sp21) :=
  propLogic20 _ _ fact343 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1164 : TopologyByExample.TDSpace (sp46) :=
  propLogic20 _ _ fact368 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1165 : ¬(T1Space (sp46)) :=
  have _h2527 : Nonempty (sp66) := condition418
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1166 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h2530 : Nonempty (sp66) := condition418
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1167 : ¬(T2Space (sp46)) :=
  have _h2533 : Nonempty (sp66) := condition418
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1168 : TopologyByExample.DSpace (sp46) :=
  propLogic20 _ _ fact372 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1169 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic16 _ _ fact373 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1170 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic16 _ _ fact374 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1171 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic13 _ _ fact375 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1172 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic25 _ _ _ fact376 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1173 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic16 _ _ fact377 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1174 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic16 _ _ fact378 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1175 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic20 _ _ fact379 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1176 : ¬(CompactSpace (sp46)) :=
  propLogic16 _ _ fact380 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1177 : LocallyCompactSpace (sp46) :=
  propLogic20 _ _ fact381 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1178 : ¬(PrespectralSpace (sp46)) :=
  propLogic16 _ _ fact382 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1179 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic20 _ _ fact383 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1180 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic16 _ _ fact384 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1181 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h2562 : Nonempty (sp66) := condition418
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1182 : ¬(Finite (sp46)) :=
  propLogic16 _ _ fact386 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1183 : ¬(Countable (sp46)) :=
  propLogic16 _ _ fact387 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1184 : FirstCountableTopology (sp46) :=
  propLogic20 _ _ fact388 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1185 : ¬(SecondCountableTopology (sp46)) :=
  propLogic16 _ _ fact389 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1186 : BaireSpace (sp46) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1187 : T0Space (sp46) :=
  propLogic20 _ _ fact391 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1188 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic21 _ _ _ Shared03.fact147 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1189 : ¬(T1Space (sp58)) :=
  propLogic21 _ _ _ Shared02.fact1035 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1190 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic21 _ _ _ Shared02.fact1025 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1191 : ¬(T2Space (sp58)) :=
  propLogic21 _ _ _ Shared02.fact1037 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1192 : TopologyByExample.DSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact371 Shared03.fact523 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1193 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact379 Shared03.fact525 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1194 : TopologyByExample.SoberSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact377 Shared03.fact524 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1195 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic14 _ _ _ Shared02.fact349 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1196 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic14 _ _ _ Shared02.fact375 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1197 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic14 _ _ _ Shared02.fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1198 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic14 _ _ _ Shared02.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1199 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact367 Shared03.fact105 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1200 : ¬(CompactSpace (sp58)) :=
  propLogic14 _ _ _ Shared02.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1201 : LocallyCompactSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact366 Shared03.fact104 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1202 : ¬(PrespectralSpace (sp58)) :=
  propLogic14 _ _ _ Shared02.fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1203 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact364 Shared02.fact995 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1204 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic14 _ _ _ Shared02.fact374 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1205 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic14 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1206 : ¬(Finite (sp58)) :=
  propLogic14 _ _ _ Shared02.fact372 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1207 : ¬(Countable (sp58)) :=
  propLogic14 _ _ _ Shared02.fact370 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1208 : FirstCountableTopology (sp58) :=
  propLogic64 _ _ _ Shared02.fact373 Shared03.fact550 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1209 : ¬(SecondCountableTopology (sp58)) :=
  propLogic14 _ _ _ Shared02.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1210 : BaireSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact361 Shared00.fact287 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1211 : T0Space (sp58) :=
  propLogic64 _ _ _ Shared02.fact378 Shared03.fact153 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1212 : TopologyByExample.TDSpace (sp63) :=
  propLogic42 _ _ Shared02.fact362 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1213 : ¬(T1Space (sp63)) :=
  have _h2627 : Nonempty TopologyByExample.LongRay := condition271
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1214 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2630 : Nonempty TopologyByExample.LongRay := condition271
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1215 : ¬(T2Space (sp63)) :=
  have _h2633 : Nonempty TopologyByExample.LongRay := condition271
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1216 : TopologyByExample.DSpace (sp63) :=
  propLogic42 _ _ Shared02.fact371 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1217 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic42 _ _ Shared02.fact379 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1218 : TopologyByExample.SoberSpace (sp63) :=
  propLogic42 _ _ Shared02.fact377 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1219 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic22 _ _ Shared02.fact349 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1220 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic98 _ _ _ Shared02.fact375 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1221 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic46 _ _ Shared02.fact356 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1222 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic46 _ _ Shared02.fact363 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1223 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic42 _ _ Shared02.fact367 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1224 : ¬(CompactSpace (sp63)) :=
  propLogic46 _ _ Shared02.fact365 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1225 : LocallyCompactSpace (sp63) :=
  propLogic42 _ _ Shared02.fact366 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1226 : ¬(PrespectralSpace (sp63)) :=
  propLogic46 _ _ Shared02.fact355 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1227 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic42 _ _ Shared02.fact364 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1228 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic46 _ _ Shared02.fact374 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1229 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2662 : Nonempty TopologyByExample.LongRay := condition271
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1230 : ¬(Finite (sp63)) :=
  propLogic46 _ _ Shared02.fact372 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1231 : ¬(Countable (sp63)) :=
  propLogic46 _ _ Shared02.fact370 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1232 : FirstCountableTopology (sp63) :=
  propLogic42 _ _ Shared02.fact373 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1233 : ¬(SecondCountableTopology (sp63)) :=
  propLogic46 _ _ Shared02.fact376 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1234 : BaireSpace (sp63) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1235 : T0Space (sp63) :=
  propLogic42 _ _ Shared02.fact378 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1236 : TopologyByExample.TDSpace (sp64) :=
  propLogic20 _ _ Shared02.fact362 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1237 : ¬(T1Space (sp64)) :=
  have _h2679 : Nonempty TopologyByExample.LongRay := condition271
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1238 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2682 : Nonempty TopologyByExample.LongRay := condition271
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1239 : ¬(T2Space (sp64)) :=
  have _h2685 : Nonempty TopologyByExample.LongRay := condition271
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1240 : TopologyByExample.DSpace (sp64) :=
  propLogic20 _ _ Shared02.fact371 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1241 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic20 _ _ Shared02.fact379 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1242 : TopologyByExample.SoberSpace (sp64) :=
  propLogic20 _ _ Shared02.fact377 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1243 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic16 _ _ Shared02.fact349 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1244 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic16 _ _ Shared02.fact375 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1245 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic16 _ _ Shared02.fact356 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1246 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic16 _ _ Shared02.fact363 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1247 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic20 _ _ Shared02.fact367 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1248 : CompactSpace (sp64) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1249 : LocallyCompactSpace (sp64) :=
  propLogic20 _ _ Shared02.fact366 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1250 : ¬(PrespectralSpace (sp64)) :=
  propLogic16 _ _ Shared02.fact355 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1251 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic20 _ _ Shared02.fact364 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1252 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic16 _ _ Shared02.fact374 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1253 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2714 : Nonempty TopologyByExample.LongRay := condition271
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1254 : ¬(Finite (sp64)) :=
  propLogic16 _ _ Shared02.fact372 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1255 : ¬(Countable (sp64)) :=
  propLogic16 _ _ Shared02.fact370 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1256 : FirstCountableTopology (sp64) :=
  propLogic20 _ _ Shared02.fact373 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1257 : ¬(SecondCountableTopology (sp64)) :=
  propLogic16 _ _ Shared02.fact376 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1258 : BaireSpace (sp64) :=
  propLogic20 _ _ Shared02.fact361 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1259 : T0Space (sp64) :=
  propLogic20 _ _ Shared02.fact378 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1260 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic59 _ _ _ Shared01.fact809 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1261 : ¬(T1Space (sp32)) :=
  propLogic59 _ _ _ Shared01.fact813 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1262 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic59 _ _ _ Shared01.fact802 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1263 : ¬(T2Space (sp32)) :=
  propLogic59 _ _ _ Shared01.fact815 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1264 : TopologyByExample.DSpace (sp32) :=
  propLogic63 _ _ _ Shared01.fact226 Shared01.fact796 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1265 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic63 _ _ _ Shared01.fact235 Shared01.fact816 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1266 : TopologyByExample.SoberSpace (sp32) :=
  propLogic63 _ _ _ Shared01.fact221 Shared01.fact808 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1267 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic58 _ _ _ Shared01.fact205 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1268 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic58 _ _ _ Shared01.fact233 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1269 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic58 _ _ _ Shared01.fact211 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1270 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic58 _ _ _ Shared01.fact210 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1271 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic58 _ _ _ Shared01.fact222 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1272 : ¬(CompactSpace (sp32)) :=
  propLogic58 _ _ _ Shared01.fact217 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1273 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic58 _ _ _ Shared01.fact209 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1274 : ¬(PrespectralSpace (sp32)) :=
  propLogic58 _ _ _ Shared01.fact218 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1275 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic59 _ _ _ Shared01.fact788 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1276 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic58 _ _ _ Shared01.fact231 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1277 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic58 _ _ _ Shared01.fact236 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1278 : ¬(Finite (sp32)) :=
  propLogic58 _ _ _ Shared01.fact228 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1279 : ¬(Countable (sp32)) :=
  propLogic58 _ _ _ Shared01.fact225 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1280 : FirstCountableTopology (sp32) :=
  propLogic63 _ _ _ Shared01.fact230 Shared01.fact799 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1281 : SecondCountableTopology (sp32) :=
  propLogic63 _ _ _ Shared01.fact229 Shared01.fact806 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1282 : BaireSpace (sp32) :=
  propLogic63 _ _ _ Shared01.fact212 Shared01.fact781 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1283 : T0Space (sp32) :=
  propLogic63 _ _ _ Shared01.fact234 Shared01.fact811 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1284 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic16 _ _ fact1260 («conditional_rule.open-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1285 : Nonempty TopologyByExample.Telophase := by
  have h2781 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2781
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1286 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2782 : Nonempty TopologyByExample.Telophase := condition1285
  let : Nonempty TopologyByExample.Telophase := h2782
  have h2783 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  let : Nonempty TopologyByExample.NatTopScottSpace := h2783
  have h2780 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2780
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1287 : Nonempty (sp32) := by
  have h2784 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1286
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2784
  have h2779 : Nonempty (sp32) := inferInstance
  exact h2779
private theorem fact1288 : ¬(T1Space (sp14)) :=
  have _h2785 : Nonempty (sp32) := condition1287
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact1289 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2788 : Nonempty (sp32) := condition1287
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact1290 : ¬(T2Space (sp14)) :=
  have _h2791 : Nonempty (sp32) := condition1287
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact1291 : TopologyByExample.DSpace (sp14) :=
  propLogic20 _ _ fact1264 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact1292 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic20 _ _ fact1265 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact1293 : TopologyByExample.SoberSpace (sp14) :=
  propLogic20 _ _ fact1266 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact1294 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic16 _ _ fact1267 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact1295 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic16 _ _ fact1268 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact1296 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic16 _ _ fact1269 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact1297 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic16 _ _ fact1270 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact1298 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic16 _ _ fact1271 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact1299 : CompactSpace (sp14) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact1300 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic16 _ _ fact1273 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact1301 : ¬(PrespectralSpace (sp14)) :=
  propLogic16 _ _ fact1274 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact1302 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic16 _ _ fact1275 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact1303 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic16 _ _ fact1276 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact1304 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2820 : Nonempty (sp32) := condition1287
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1305 : ¬(Finite (sp14)) :=
  propLogic16 _ _ fact1278 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact1306 : ¬(Countable (sp14)) :=
  propLogic16 _ _ fact1279 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact1307 : FirstCountableTopology (sp14) :=
  propLogic20 _ _ fact1280 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact1308 : SecondCountableTopology (sp14) :=
  propLogic20 _ _ fact1281 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact1309 : BaireSpace (sp14) :=
  propLogic20 _ _ fact1282 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact1310 : T0Space (sp14) :=
  propLogic20 _ _ fact1283 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact1311 : TopologyByExample.TDSpace (sp26) :=
  propLogic20 _ _ fact30 («conditional_rule.closed-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1312 : Nonempty (sp51) := by
  have h2838 : Nonempty (sp68) := condition32
  let : Nonempty (sp68) := h2838
  have h2839 : Nonempty TopologyByExample.NatUpperSpace := condition33
  let : Nonempty TopologyByExample.NatUpperSpace := h2839
  have h2837 : Nonempty (sp51) := inferInstance
  exact h2837
private theorem fact1313 : ¬(T1Space (sp26)) :=
  have _h2840 : Nonempty (sp51) := condition1312
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1314 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h2843 : Nonempty (sp51) := condition1312
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1315 : ¬(T2Space (sp26)) :=
  have _h2846 : Nonempty (sp51) := condition1312
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1316 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic16 _ _ fact40 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1317 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic16 _ _ fact42 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1318 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic16 _ _ fact44 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1319 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic13 _ _ fact442 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1320 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic25 _ _ _ fact443 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1321 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic16 _ _ fact444 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1322 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic16 _ _ fact445 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1323 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic20 _ _ fact70 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1324 : ¬(CompactSpace (sp26)) :=
  propLogic16 _ _ fact72 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1325 : LocallyCompactSpace (sp26) :=
  propLogic20 _ _ fact74 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1326 : ¬(PrespectralSpace (sp26)) :=
  propLogic16 _ _ fact446 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1327 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic16 _ _ fact77 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1328 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic16 _ _ fact447 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1329 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h2875 : Nonempty (sp51) := condition1312
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1330 : ¬(Finite (sp26)) :=
  propLogic16 _ _ fact449 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1331 : ¬(Countable (sp26)) :=
  propLogic16 _ _ fact450 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1332 : FirstCountableTopology (sp26) :=
  propLogic20 _ _ fact452 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1333 : SecondCountableTopology (sp26) :=
  propLogic20 _ _ fact454 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1334 : BaireSpace (sp26) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1335 : T0Space (sp26) :=
  propLogic20 _ _ fact105 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1336 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic16 _ _ fact455 («conditional_rule.closed-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1337 : Nonempty (sp30) := by
  have h2893 : Nonempty (sp68) := condition32
  let : Nonempty (sp68) := h2893
  have h2892 : Nonempty (sp30) := inferInstance
  exact h2892
private theorem fact1338 : ¬(T1Space (sp11)) :=
  have _h2894 : Nonempty (sp30) := condition1337
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact1339 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2897 : Nonempty (sp30) := condition1337
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact1340 : ¬(T2Space (sp11)) :=
  have _h2900 : Nonempty (sp30) := condition1337
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact1341 : TopologyByExample.DSpace (sp11) :=
  propLogic20 _ _ fact459 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1342 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic16 _ _ fact460 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1343 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic16 _ _ fact461 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1344 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic13 _ _ fact462 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1345 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic25 _ _ _ fact463 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1346 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic16 _ _ fact464 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1347 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic16 _ _ fact465 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1348 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic20 _ _ fact466 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1349 : ¬(CompactSpace (sp11)) :=
  propLogic16 _ _ fact467 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1350 : LocallyCompactSpace (sp11) :=
  propLogic20 _ _ fact468 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1351 : ¬(PrespectralSpace (sp11)) :=
  propLogic16 _ _ fact469 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1352 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic16 _ _ fact470 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1353 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic16 _ _ fact471 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1354 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2929 : Nonempty (sp30) := condition1337
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1355 : ¬(Finite (sp11)) :=
  propLogic16 _ _ fact473 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1356 : ¬(Countable (sp11)) :=
  propLogic16 _ _ fact474 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1357 : FirstCountableTopology (sp11) :=
  propLogic20 _ _ fact475 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1358 : SecondCountableTopology (sp11) :=
  propLogic20 _ _ fact476 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1359 : BaireSpace (sp11) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1360 : T0Space (sp11) :=
  propLogic20 _ _ fact478 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1361 : ¬(TopologyByExample.TDSpace (sp49)) :=
  have _h2944 : Nonempty (sp68) := condition32
  have _h2945 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  propLogic21 _ _ _ Shared03.fact147 («conditional_rule.product-t-d» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1362 : ¬(T1Space (sp49)) :=
  have _h2948 : Nonempty (sp68) := condition32
  have _h2949 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  propLogic21 _ _ _ Shared02.fact1035 («conditional_rule.product-t1» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1363 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2952 : Nonempty (sp68) := condition32
  have _h2953 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  propLogic50 _ _ _ Shared01.fact258 («conditional_rule.product-kc-space-factors» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1364 : ¬(T2Space (sp49)) :=
  have _h2956 : Nonempty (sp68) := condition32
  have _h2957 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  propLogic14 _ _ _ Shared01.fact262 («conditional_rule.product-t2» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1365 : TopologyByExample.DSpace (sp49) :=
  propLogic18 _ _ _ Shared01.fact255 Shared03.fact523 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1366 : TopologyByExample.SoberSpace (sp49) :=
  propLogic18 _ _ _ Shared01.fact260 Shared03.fact524 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1367 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic3 _ _ fact1366 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact1368 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h2966 : Nonempty (sp68) := condition32
  have _h2967 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  propLogic14 _ _ _ Shared01.fact239 («conditional_rule.product-alexandrov» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1369 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h2970 : Nonempty (sp68) := condition32
  have _h2971 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  propLogic24 _ _ _ _ _ Shared01.fact259 («conditional_rule.product-scott-transfers» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1370 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h2974 : Nonempty (sp68) := condition32
  have _h2975 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  propLogic14 _ _ _ Shared01.fact238 («conditional_rule.product-b-space» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1371 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h2978 : Nonempty (sp68) := condition32
  have _h2979 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  propLogic14 _ _ _ Shared01.fact244 («conditional_rule.product-c-space» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1372 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic18 _ _ _ Shared01.fact252 Shared03.fact105 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1373 : ¬(CompactSpace (sp49)) :=
  have _h2984 : Nonempty (sp68) := condition32
  have _h2985 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  propLogic14 _ _ _ Shared01.fact248 («conditional_rule.product-compact» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1374 : LocallyCompactSpace (sp49) :=
  propLogic18 _ _ _ Shared01.fact251 Shared03.fact104 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1375 : ¬(PrespectralSpace (sp49)) :=
  have _h2990 : Nonempty (sp68) := condition32
  have _h2991 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  propLogic14 _ _ _ Shared01.fact237 («conditional_rule.product-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1376 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h2994 : Nonempty (sp68) := condition32
  have _h2995 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  propLogic60 _ _ _ _ _ Shared01.fact245 («conditional_rule.product-coherent-transfers» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1377 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h2998 : Nonempty (sp68) := condition32
  have _h2999 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  propLogic14 _ _ _ Shared01.fact256 («conditional_rule.product-noetherian» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1378 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3002 : Nonempty (sp68) := condition32
  have _h3003 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  propLogic14 _ _ _ Shared01.fact263 («conditional_rule.product-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1379 : ¬(Finite (sp49)) :=
  have _h3006 : Nonempty (sp68) := condition32
  have _h3007 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  propLogic14 _ _ _ Shared01.fact257 («conditional_rule.product-finite» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1380 : ¬(Countable (sp49)) :=
  have _h3010 : Nonempty (sp68) := condition32
  have _h3011 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  propLogic14 _ _ _ Shared01.fact254 («conditional_rule.product-countable» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1381 : FirstCountableTopology (sp49) :=
  propLogic18 _ _ _ fact451 Shared03.fact550 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1382 : SecondCountableTopology (sp49) :=
  propLogic18 _ _ _ fact453 Shared03.fact549 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1383 : BaireSpace (sp49) :=
  have _h3018 : Nonempty (sp68) := condition32
  have _h3019 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  propLogic51 _ _ _ _ _ _ _ Shared01.fact241 Shared03.fact104 Shared03.fact525 («conditional_rule.product-baire-transfers» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1384 : T0Space (sp49) :=
  propLogic18 _ _ _ Shared01.fact261 Shared03.fact153 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1385 : TopologyByExample.TDSpace (sp54) :=
  propLogic42 _ _ Shared01.fact243 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1386 : ¬(T1Space (sp54)) :=
  have _h3026 : Nonempty (sp68) := condition32
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1387 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h3029 : Nonempty (sp68) := condition32
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1388 : ¬(T2Space (sp54)) :=
  have _h3032 : Nonempty (sp68) := condition32
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1389 : TopologyByExample.DSpace (sp54) :=
  propLogic42 _ _ Shared01.fact255 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1390 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic42 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1391 : TopologyByExample.SoberSpace (sp54) :=
  propLogic42 _ _ Shared01.fact260 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1392 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic22 _ _ Shared01.fact239 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1393 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic98 _ _ _ Shared01.fact259 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1394 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic46 _ _ Shared01.fact238 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1395 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic46 _ _ Shared01.fact244 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1396 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic42 _ _ Shared01.fact252 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1397 : ¬(CompactSpace (sp54)) :=
  propLogic46 _ _ Shared01.fact248 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1398 : LocallyCompactSpace (sp54) :=
  propLogic42 _ _ Shared01.fact251 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1399 : ¬(PrespectralSpace (sp54)) :=
  propLogic46 _ _ Shared01.fact237 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1400 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic46 _ _ Shared01.fact245 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1401 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic46 _ _ Shared01.fact256 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1402 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h3061 : Nonempty (sp68) := condition32
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1403 : ¬(Finite (sp54)) :=
  propLogic46 _ _ Shared01.fact257 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1404 : ¬(Countable (sp54)) :=
  propLogic46 _ _ Shared01.fact254 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1405 : FirstCountableTopology (sp54) :=
  propLogic42 _ _ fact451 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1406 : SecondCountableTopology (sp54) :=
  propLogic42 _ _ fact453 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1407 : BaireSpace (sp54) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1408 : T0Space (sp54) :=
  propLogic42 _ _ Shared01.fact261 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1409 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic16 _ _ fact527 («conditional_rule.closed-extension-t-d» (X := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1410 : Nonempty (CofiniteTopology ℕ) := by
  have h3081 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3081
  have h3080 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3081
    exact (inferInstance))
  exact h3080
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1411 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3082 : Nonempty (CofiniteTopology ℕ) := condition1410
  let : Nonempty (CofiniteTopology ℕ) := h3082
  have h3083 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  let : Nonempty TopologyByExample.NatTopScottSpace := h3083
  have h3079 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3079
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1412 : Nonempty (sp10) := by
  have h3084 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1411
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3084
  have h3078 : Nonempty (sp10) := inferInstance
  exact h3078
private theorem fact1413 : ¬(T1Space (sp1)) :=
  have _h3085 : Nonempty (sp10) := condition1412
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp10)))
private theorem fact1414 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3088 : Nonempty (sp10) := condition1412
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp10)))
private theorem fact1415 : ¬(T2Space (sp1)) :=
  have _h3091 : Nonempty (sp10) := condition1412
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp10)))
private theorem fact1416 : TopologyByExample.DSpace (sp1) :=
  propLogic20 _ _ fact532 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1417 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic16 _ _ fact533 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1418 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic16 _ _ fact534 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1419 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic13 _ _ fact535 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1420 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic25 _ _ _ fact536 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1421 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic16 _ _ fact537 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1422 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic16 _ _ fact538 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1423 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic20 _ _ fact540 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1424 : ¬(CompactSpace (sp1)) :=
  propLogic16 _ _ fact544 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1425 : LocallyCompactSpace (sp1) :=
  propLogic20 _ _ fact546 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1426 : PrespectralSpace (sp1) :=
  propLogic20 _ _ fact548 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1427 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic16 _ _ fact550 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1428 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic16 _ _ fact552 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1429 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3120 : Nonempty (sp10) := condition1412
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp10)))
private theorem fact1430 : ¬(Finite (sp1)) :=
  propLogic16 _ _ fact554 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1431 : ¬(Countable (sp1)) :=
  propLogic16 _ _ fact556 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1432 : FirstCountableTopology (sp1) :=
  propLogic20 _ _ fact558 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1433 : SecondCountableTopology (sp1) :=
  propLogic20 _ _ fact560 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1434 : BaireSpace (sp1) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1435 : T0Space (sp1) :=
  propLogic20 _ _ fact563 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1436 : TopologyByExample.TDSpace (sp13) :=
  propLogic20 _ _ fact564 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1437 : Nonempty (sp33) := by
  have h3138 : Nonempty TopologyByExample.KhalimskyLine := condition541
  let : Nonempty TopologyByExample.KhalimskyLine := h3138
  have h3137 : Nonempty (sp33) := inferInstance
  exact h3137
private theorem fact1438 : ¬(T1Space (sp13)) :=
  have _h3139 : Nonempty (sp33) := condition1437
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1439 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h3142 : Nonempty (sp33) := condition1437
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1440 : ¬(T2Space (sp13)) :=
  have _h3145 : Nonempty (sp33) := condition1437
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1441 : TopologyByExample.DSpace (sp13) :=
  propLogic20 _ _ fact568 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1442 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic16 _ _ fact569 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1443 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic16 _ _ fact570 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1444 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic13 _ _ fact571 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1445 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic25 _ _ _ fact572 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1446 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic16 _ _ fact573 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1447 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic16 _ _ fact574 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1448 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic20 _ _ fact575 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1449 : ¬(CompactSpace (sp13)) :=
  propLogic16 _ _ fact576 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1450 : LocallyCompactSpace (sp13) :=
  propLogic20 _ _ fact577 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1451 : PrespectralSpace (sp13) :=
  propLogic20 _ _ fact578 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1452 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic16 _ _ fact579 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1453 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic16 _ _ fact580 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1454 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h3174 : Nonempty (sp33) := condition1437
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1455 : ¬(Finite (sp13)) :=
  propLogic16 _ _ fact582 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1456 : ¬(Countable (sp13)) :=
  propLogic16 _ _ fact583 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1457 : FirstCountableTopology (sp13) :=
  propLogic20 _ _ fact584 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1458 : SecondCountableTopology (sp13) :=
  propLogic20 _ _ fact585 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1459 : BaireSpace (sp13) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1460 : T0Space (sp13) :=
  propLogic20 _ _ fact587 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1461 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic12 _ _ _ Shared03.fact147 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1462 : ¬(T1Space (sp24)) :=
  propLogic12 _ _ _ Shared02.fact1035 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1463 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic12 _ _ _ Shared02.fact1025 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1464 : ¬(T2Space (sp24)) :=
  propLogic12 _ _ _ Shared02.fact1037 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1465 : TopologyByExample.DSpace (sp24) :=
  propLogic19 _ _ _ Shared03.fact523 fact531 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1466 : TopologyByExample.SoberSpace (sp50) :=
  propLogic38 _ _ _ Shared02.fact336 Shared03.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1467 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic3 _ _ fact1466 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact1468 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic19 _ _ _ Shared03.fact525 fact1467 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1469 : TopologyByExample.SoberSpace (sp24) :=
  propLogic19 _ _ _ Shared03.fact524 fact1466 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1470 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic12 _ _ _ Shared03.fact516 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1471 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h3210 : Nonempty TopologyByExample.KhalimskyLine := condition541
  have _h3211 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition542
  propLogic80 _ _ _ _ _ Shared03.fact21 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1472 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic15 _ _ _ fact1471 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1473 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h3216 : Nonempty TopologyByExample.KhalimskyLine := condition541
  have _h3217 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition542
  propLogic59 _ _ _ Shared03.fact5 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1474 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic15 _ _ _ fact1473 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1475 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h3222 : Nonempty TopologyByExample.KhalimskyLine := condition541
  have _h3223 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition542
  propLogic59 _ _ _ Shared03.fact4 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1476 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic15 _ _ _ fact1475 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1477 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic19 _ _ _ Shared03.fact105 fact539 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1478 : ¬(CompactSpace (sp24)) :=
  propLogic15 _ _ _ fact543 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1479 : LocallyCompactSpace (sp24) :=
  propLogic19 _ _ _ Shared03.fact104 fact545 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1480 : PrespectralSpace (sp24) :=
  propLogic19 _ _ _ Shared03.fact535 fact547 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1481 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic15 _ _ _ fact549 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1482 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic15 _ _ _ fact551 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1483 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic12 _ _ _ Shared02.fact1041 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1484 : ¬(Finite (sp24)) :=
  propLogic12 _ _ _ Shared03.fact958 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1485 : ¬(Countable (sp24)) :=
  propLogic15 _ _ _ fact555 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1486 : FirstCountableTopology (sp24) :=
  propLogic19 _ _ _ Shared03.fact550 fact557 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1487 : SecondCountableTopology (sp24) :=
  propLogic19 _ _ _ Shared03.fact549 fact559 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1488 : BaireSpace (sp50) :=
  have _h3250 : Nonempty TopologyByExample.KhalimskyLine := condition541
  have _h3251 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition542
  propLogic56 _ _ _ _ _ _ _ Shared03.fact881 Shared03.fact7 Shared03.fact9 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1489 : BaireSpace (sp24) :=
  propLogic19 _ _ _ Shared00.fact287 fact1488 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1490 : T0Space (sp24) :=
  propLogic19 _ _ _ Shared03.fact153 fact562 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1491 : TopologyByExample.TDSpace (sp50) :=
  propLogic38 _ _ _ Shared02.fact338 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1492 : ¬(T1Space (sp50)) :=
  have _h3259 : Nonempty TopologyByExample.KhalimskyLine := condition541
  have _h3260 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition542
  propLogic58 _ _ _ Shared03.fact929 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1493 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3263 : Nonempty TopologyByExample.KhalimskyLine := condition541
  have _h3264 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition542
  propLogic62 _ _ _ Shared03.fact19 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1494 : ¬(T2Space (sp50)) :=
  have _h3267 : Nonempty TopologyByExample.KhalimskyLine := condition541
  have _h3268 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition542
  propLogic59 _ _ _ Shared03.fact24 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1495 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h3271 : Nonempty TopologyByExample.KhalimskyLine := condition541
  have _h3272 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition542
  propLogic59 _ _ _ Shared03.fact3 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1496 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3275 : Nonempty TopologyByExample.KhalimskyLine := condition541
  have _h3276 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition542
  propLogic59 _ _ _ Shared03.fact1 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1497 : ¬(Finite (sp50)) :=
  have _h3279 : Nonempty TopologyByExample.KhalimskyLine := condition541
  have _h3280 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition542
  propLogic59 _ _ _ Shared03.fact16 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1498 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic16 _ _ fact655 («conditional_rule.closed-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1499 : Nonempty (sp15) := by
  have h3286 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  let : Nonempty TopologyByExample.NatTopScottSpace := h3286
  have h3285 : Nonempty (sp15) := inferInstance
  exact h3285
private theorem fact1500 : ¬(T1Space (sp2)) :=
  have _h3287 : Nonempty (sp15) := condition1499
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact1501 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h3290 : Nonempty (sp15) := condition1499
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact1502 : ¬(T2Space (sp2)) :=
  have _h3293 : Nonempty (sp15) := condition1499
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact1503 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic16 _ _ fact660 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1504 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic16 _ _ fact662 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1505 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic16 _ _ fact664 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1506 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic13 _ _ fact665 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1507 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic25 _ _ _ fact667 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1508 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic16 _ _ fact669 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1509 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic16 _ _ fact671 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1510 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic20 _ _ fact673 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1511 : ¬(CompactSpace (sp2)) :=
  propLogic16 _ _ fact675 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1512 : LocallyCompactSpace (sp2) :=
  propLogic20 _ _ fact677 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1513 : PrespectralSpace (sp2) :=
  propLogic20 _ _ fact679 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1514 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic20 _ _ fact681 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1515 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic16 _ _ fact683 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1516 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h3322 : Nonempty (sp15) := condition1499
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1517 : ¬(Finite (sp2)) :=
  propLogic16 _ _ fact685 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1518 : Countable (sp2) :=
  propLogic20 _ _ fact687 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1519 : FirstCountableTopology (sp2) :=
  propLogic20 _ _ fact689 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1520 : SecondCountableTopology (sp2) :=
  propLogic20 _ _ fact691 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1521 : BaireSpace (sp2) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1522 : T0Space (sp2) :=
  propLogic20 _ _ fact695 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1523 : TopologyByExample.TDSpace (sp19) :=
  propLogic20 _ _ fact696 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1524 : Nonempty (sp40) := by
  have h3340 : Nonempty TopologyByExample.KhalimskyLine := condition541
  let : Nonempty TopologyByExample.KhalimskyLine := h3340
  have h3339 : Nonempty (sp40) := inferInstance
  exact h3339
private theorem fact1525 : ¬(T1Space (sp19)) :=
  have _h3341 : Nonempty (sp40) := condition1524
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1526 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h3344 : Nonempty (sp40) := condition1524
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1527 : ¬(T2Space (sp19)) :=
  have _h3347 : Nonempty (sp40) := condition1524
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1528 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic16 _ _ fact659 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1529 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic16 _ _ fact661 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1530 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic16 _ _ fact663 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1531 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic13 _ _ fact700 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1532 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic25 _ _ _ fact666 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1533 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic16 _ _ fact668 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1534 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic16 _ _ fact670 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1535 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic20 _ _ fact672 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1536 : ¬(CompactSpace (sp19)) :=
  propLogic16 _ _ fact674 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1537 : LocallyCompactSpace (sp19) :=
  propLogic20 _ _ fact676 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1538 : PrespectralSpace (sp19) :=
  propLogic20 _ _ fact678 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1539 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic20 _ _ fact680 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1540 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic16 _ _ fact682 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1541 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h3376 : Nonempty (sp40) := condition1524
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1542 : ¬(Finite (sp19)) :=
  propLogic16 _ _ fact702 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1543 : Countable (sp19) :=
  propLogic20 _ _ fact686 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1544 : FirstCountableTopology (sp19) :=
  propLogic20 _ _ fact688 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1545 : SecondCountableTopology (sp19) :=
  propLogic20 _ _ fact690 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1546 : BaireSpace (sp19) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1547 : T0Space (sp19) :=
  propLogic20 _ _ fact694 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1548 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic16 _ _ fact703 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1549 : ¬(T1Space (sp16)) :=
  have _h3393 : Nonempty (sp38) := condition782
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1550 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h3396 : Nonempty (sp38) := condition782
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1551 : ¬(T2Space (sp16)) :=
  have _h3399 : Nonempty (sp38) := condition782
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1552 : TopologyByExample.DSpace (sp16) :=
  propLogic20 _ _ fact707 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1553 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic16 _ _ fact708 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1554 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic16 _ _ fact709 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1555 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic13 _ _ fact710 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1556 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic25 _ _ _ fact711 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1557 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic16 _ _ fact712 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1558 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic16 _ _ fact713 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1559 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic20 _ _ fact714 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1560 : ¬(CompactSpace (sp16)) :=
  propLogic16 _ _ fact715 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1561 : LocallyCompactSpace (sp16) :=
  propLogic20 _ _ fact716 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1562 : PrespectralSpace (sp16) :=
  propLogic20 _ _ fact717 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1563 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic20 _ _ fact718 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1564 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic16 _ _ fact719 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1565 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h3428 : Nonempty (sp38) := condition782
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1566 : ¬(Finite (sp16)) :=
  propLogic16 _ _ fact721 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1567 : Countable (sp16) :=
  propLogic20 _ _ fact722 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1568 : FirstCountableTopology (sp16) :=
  propLogic20 _ _ fact723 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1569 : SecondCountableTopology (sp16) :=
  propLogic20 _ _ fact724 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1570 : BaireSpace (sp16) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1571 : T0Space (sp16) :=
  propLogic20 _ _ fact726 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1572 : TopologyByExample.TDSpace (sp41) :=
  propLogic20 _ _ fact727 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1573 : ¬(T1Space (sp41)) :=
  have _h3445 : Nonempty (sp65) := condition807
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1574 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h3448 : Nonempty (sp65) := condition807
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1575 : ¬(T2Space (sp41)) :=
  have _h3451 : Nonempty (sp65) := condition807
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1576 : TopologyByExample.DSpace (sp41) :=
  propLogic20 _ _ fact731 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1577 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic16 _ _ fact732 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1578 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic16 _ _ fact733 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1579 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic13 _ _ fact734 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1580 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic25 _ _ _ fact735 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1581 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic16 _ _ fact736 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1582 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic16 _ _ fact737 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1583 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic20 _ _ fact738 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1584 : ¬(CompactSpace (sp41)) :=
  propLogic16 _ _ fact739 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1585 : LocallyCompactSpace (sp41) :=
  propLogic20 _ _ fact740 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1586 : PrespectralSpace (sp41) :=
  propLogic20 _ _ fact741 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1587 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic20 _ _ fact742 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1588 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic16 _ _ fact743 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1589 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h3480 : Nonempty (sp65) := condition807
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1590 : ¬(Finite (sp41)) :=
  propLogic16 _ _ fact745 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1591 : Countable (sp41) :=
  propLogic20 _ _ fact746 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1592 : FirstCountableTopology (sp41) :=
  propLogic20 _ _ fact747 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1593 : SecondCountableTopology (sp41) :=
  propLogic20 _ _ fact748 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1594 : BaireSpace (sp41) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1595 : T0Space (sp41) :=
  propLogic20 _ _ fact750 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1596 : TopologyByExample.DSpace (sp55) :=
  propLogic63 _ _ _ Shared03.fact523 Shared03.fact916 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1597 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic63 _ _ _ Shared03.fact525 Shared02.fact342 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1598 : TopologyByExample.SoberSpace (sp55) :=
  propLogic63 _ _ _ Shared03.fact524 Shared02.fact336 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1599 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic63 _ _ _ Shared02.fact1029 Shared03.fact917 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1600 : BaireSpace (sp55) :=
  propLogic63 _ _ _ Shared00.fact287 Shared03.fact881 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1601 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic46 _ _ fact781 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1602 : ¬(T1Space (sp3)) :=
  propLogic2 _ _ fact1601 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1603 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic46 _ _ fact787 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1604 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic1 _ _ fact1603 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1605 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp18)))
private theorem fact1606 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp18)) :=
  have _h3517 : Nonempty (sp38) := condition782
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1607 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic22 _ _ fact1606 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp18)))
private theorem fact1608 : ¬(T2Space (sp3)) :=
  propLogic33 _ _ _ fact1605 fact1607 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1609 : TopologyByExample.DSpace (sp3) :=
  propLogic42 _ _ fact786 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1610 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic46 _ _ fact788 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1611 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic22 _ _ fact789 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1612 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic98 _ _ _ fact790 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1613 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic46 _ _ fact791 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1614 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic46 _ _ fact792 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1615 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic42 _ _ fact793 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1616 : CompactSpace (sp3) :=
  propLogic42 _ _ fact794 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1617 : LocallyCompactSpace (sp3) :=
  propLogic42 _ _ fact795 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1618 : PrespectralSpace (sp3) :=
  propLogic42 _ _ fact796 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1619 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic42 _ _ fact797 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1620 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic46 _ _ fact798 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1621 : PreconnectedSpace (sp3) :=
  propLogic0 _ _ fact1605 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact1622 : ¬(IndiscreteTopology (sp3)) :=
  propLogic1 _ _ fact1620 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact1623 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic48 _ _ _ fact1621 fact1622 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact1624 : ¬(Finite (sp3)) :=
  propLogic46 _ _ fact800 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1625 : Countable (sp3) :=
  propLogic42 _ _ fact801 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1626 : FirstCountableTopology (sp3) :=
  propLogic42 _ _ fact802 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1627 : SecondCountableTopology (sp3) :=
  propLogic42 _ _ fact803 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1628 : BaireSpace (sp3) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1629 : T0Space (sp3) :=
  propLogic42 _ _ fact805 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1630 : TopologyByExample.TDSpace (sp22) :=
  propLogic42 _ _ fact806 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1631 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1632 : PreconnectedSpace (sp22) :=
  propLogic0 _ _ fact1631 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1633 : TopologyByExample.HasIsolatedPoint (sp22) :=
  propLogic17 _ («conditional_rule.closed-extension-isolated-point» (X := (sp44)))
private theorem fact1634 : PreconnectedSpace (sp44) :=
  propLogic17 _ («conditional_rule.open-extension-connected» (X := (sp65)))
private theorem fact1635 : ¬(TotallyDisconnectedSpace (sp65)) :=
  propLogic59 _ _ _ Shared01.fact38 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1636 : ¬(TopologyByExample.HasDispersionPoint (sp44)) :=
  propLogic114 _ _ fact1635 («conditional_rule.open-extension-dispersion-point» (X := (sp65)))
private theorem fact1637 : ¬(CompletelyNormalSpace (sp65)) :=
  propLogic59 _ _ _ Shared01.fact23 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1638 : ¬(CompletelyNormalSpace (sp44)) :=
  propLogic16 _ _ fact1637 («conditional_rule.open-extension-completely-normal» (X := (sp65)))
private theorem fact1639 : ¬(TopologyByExample.BiconnectedSpace (sp44)) :=
  propLogic116 _ _ _ _ fact808 fact1636 fact1638 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp44)) (h1 := h1) (h3 := h3))
private theorem fact1640 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic117 _ _ _ fact1634 fact1639 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp44)))
private theorem fact1641 : ¬(Subsingleton (sp22)) :=
  propLogic2 _ _ fact1640 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp22)))
private theorem fact1642 : ¬(T1Space (sp22)) :=
  propLogic47 _ _ _ _ fact1632 fact1633 fact1641 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp22)))
private theorem fact1643 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic46 _ _ fact812 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1644 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic1 _ _ fact1643 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1645 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h3596 : Nonempty (sp65) := condition807
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp65)))
private theorem fact1646 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic22 _ _ fact1645 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1647 : ¬(T2Space (sp22)) :=
  propLogic33 _ _ _ fact1631 fact1646 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1648 : TopologyByExample.DSpace (sp22) :=
  propLogic42 _ _ fact811 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1649 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic46 _ _ fact813 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1650 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic22 _ _ fact814 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1651 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic98 _ _ _ fact815 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1652 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic46 _ _ fact816 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1653 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic46 _ _ fact817 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1654 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic42 _ _ fact818 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1655 : CompactSpace (sp22) :=
  propLogic42 _ _ fact819 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1656 : LocallyCompactSpace (sp22) :=
  propLogic42 _ _ fact820 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1657 : PrespectralSpace (sp22) :=
  propLogic42 _ _ fact821 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1658 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic42 _ _ fact822 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1659 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic46 _ _ fact823 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1660 : ¬(IndiscreteTopology (sp22)) :=
  propLogic1 _ _ fact1659 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1661 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic48 _ _ _ fact1632 fact1660 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1662 : ¬(Finite (sp22)) :=
  propLogic46 _ _ fact825 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1663 : Countable (sp22) :=
  propLogic42 _ _ fact826 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1664 : FirstCountableTopology (sp22) :=
  propLogic42 _ _ fact827 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1665 : SecondCountableTopology (sp22) :=
  propLogic42 _ _ fact828 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1666 : BaireSpace (sp22) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1667 : T0Space (sp22) :=
  propLogic42 _ _ fact830 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1668 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic16 _ _ Shared02.fact1009 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1669 : Nonempty (sp55) := by
  have h3644 : Nonempty TopologyByExample.NatTopScottSpace := condition832
  let : Nonempty TopologyByExample.NatTopScottSpace := h3644
  have h3643 : Nonempty (sp55) := inferInstance
  exact h3643
private theorem fact1670 : ¬(T1Space (sp29)) :=
  have _h3645 : Nonempty (sp55) := condition1669
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1671 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3648 : Nonempty (sp55) := condition1669
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1672 : ¬(T2Space (sp29)) :=
  have _h3651 : Nonempty (sp55) := condition1669
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1673 : TopologyByExample.DSpace (sp29) :=
  propLogic20 _ _ fact1596 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1674 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic20 _ _ fact1597 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1675 : TopologyByExample.SoberSpace (sp29) :=
  propLogic20 _ _ fact1598 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1676 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic16 _ _ Shared02.fact992 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1677 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic20 _ _ fact1599 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1678 : TopologyByExample.BSpace (sp29) :=
  propLogic20 _ _ Shared02.fact993 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1679 : TopologyByExample.CSpace (sp29) :=
  propLogic20 _ _ Shared02.fact994 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1680 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic20 _ _ Shared02.fact999 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1681 : CompactSpace (sp29) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1682 : LocallyCompactSpace (sp29) :=
  propLogic20 _ _ Shared02.fact1006 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1683 : PrespectralSpace (sp29) :=
  propLogic20 _ _ Shared02.fact998 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1684 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic20 _ _ Shared02.fact996 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1685 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic16 _ _ Shared02.fact1007 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1686 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h3680 : Nonempty (sp55) := condition1669
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1687 : ¬(Finite (sp29)) :=
  propLogic16 _ _ Shared02.fact1001 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1688 : Countable (sp29) :=
  propLogic20 _ _ Shared02.fact1000 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1689 : FirstCountableTopology (sp29) :=
  propLogic20 _ _ Shared02.fact1004 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1690 : SecondCountableTopology (sp29) :=
  propLogic20 _ _ Shared02.fact1008 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1691 : BaireSpace (sp29) :=
  propLogic20 _ _ fact1600 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1692 : T0Space (sp29) :=
  propLogic20 _ _ Shared02.fact1010 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1693 : TopologyByExample.TDSpace (sp60) :=
  propLogic20 _ _ Shared02.fact338 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1694 : ¬(T1Space (sp60)) :=
  have _h3697 : Nonempty TopologyByExample.KhalimskyLine := condition541
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1695 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3700 : Nonempty TopologyByExample.KhalimskyLine := condition541
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1696 : ¬(T2Space (sp60)) :=
  have _h3703 : Nonempty TopologyByExample.KhalimskyLine := condition541
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1697 : TopologyByExample.DSpace (sp60) :=
  propLogic20 _ _ Shared03.fact916 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1698 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic20 _ _ Shared02.fact342 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1699 : TopologyByExample.SoberSpace (sp60) :=
  propLogic20 _ _ Shared02.fact336 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1700 : AlexandrovDiscrete (sp60) :=
  propLogic20 _ _ Shared03.fact889 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1701 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic20 _ _ Shared03.fact917 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1702 : TopologyByExample.BSpace (sp60) :=
  propLogic20 _ _ Shared03.fact890 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1703 : TopologyByExample.CSpace (sp60) :=
  propLogic20 _ _ Shared03.fact915 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1704 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic20 _ _ Shared03.fact896 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1705 : CompactSpace (sp60) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1706 : LocallyCompactSpace (sp60) :=
  propLogic20 _ _ Shared03.fact895 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1707 : PrespectralSpace (sp60) :=
  propLogic20 _ _ Shared03.fact891 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1708 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic20 _ _ Shared02.fact321 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1709 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic16 _ _ Shared03.fact913 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1710 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3732 : Nonempty TopologyByExample.KhalimskyLine := condition541
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1711 : ¬(Finite (sp60)) :=
  propLogic16 _ _ Shared03.fact900 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1712 : Countable (sp60) :=
  propLogic20 _ _ Shared03.fact920 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1713 : FirstCountableTopology (sp60) :=
  propLogic20 _ _ Shared03.fact902 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1714 : SecondCountableTopology (sp60) :=
  propLogic20 _ _ Shared03.fact921 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1715 : BaireSpace (sp60) :=
  propLogic20 _ _ Shared03.fact881 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1716 : T0Space (sp60) :=
  propLogic20 _ _ Shared03.fact924 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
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
-- 00000000000101000000100: sum(long-ray, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness227 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises227 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058816 : Nat).testBit i.val) :=
  Core.mk_realises 1058816 (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_true fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow227 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact221, realises227⟩
-- 10001000000101000000100: sum(long-ray, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  Core.mk_realises 1058833 (dec_true fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_true fact233) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact242) (dec_false fact243) (dec_false fact244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact245, realises230⟩
-- 11001000000101000000100: sum(long-ray, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  Core.mk_realises 1058835 (dec_true fact246) (dec_true fact247) (dec_false fact248) (dec_false fact249) (dec_true fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact269, realises231⟩
-- 00000000000111000000100: open-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness235 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact270, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises235 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false fact270) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow235 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact295, realises235⟩
-- 00000000000101010000100: sum(long-ray, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness279 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises279 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  Core.mk_realises 1091584 (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_true fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316) (dec_false fact317) (dec_false fact318)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow279 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact319, realises279⟩
-- 00001000000101010000100: sum(long-ray, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises281 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  Core.mk_realises 1091600 (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact343, realises281⟩
-- 10001000000101010000100: sum(long-ray, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness282 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises282 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  Core.mk_realises 1091601 (dec_true fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_true fact355) (dec_false fact356) (dec_true fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_true fact364) (dec_false fact365) (dec_false fact366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact367, realises282⟩
-- 11001000000101010000100: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness283 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises283 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  Core.mk_realises 1091603 (dec_true fact368) (dec_true fact369) (dec_false fact370) (dec_false fact371) (dec_true fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_true fact379) (dec_false fact380) (dec_true fact381) (dec_false fact382) (dec_true fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_true fact388) (dec_false fact389) (dec_false fact390)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, fact391, realises283⟩
-- 00000000000111010000100: open-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness287 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact392, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises287 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  Core.mk_realises 1095680 (dec_false fact392) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_true fact404) (dec_true fact405) (dec_true fact406) (dec_false fact407) (dec_true fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_true fact413) (dec_false fact414) (dec_false fact415)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact416, realises287⟩
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact417, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact417) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_true fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_true fact429) (dec_true fact430) (dec_true fact431) (dec_false fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_true fact438) (dec_false fact439) (dec_false fact440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact441, realises290⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact30, fact34, fact36, fact38, fact40, fact42, fact44, fact442, fact443, fact444, fact445, fact70, fact72, fact74, fact446, fact77, fact447, fact448, fact449, fact450, fact452, fact454, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true fact30) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact42) (dec_false fact44) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_true fact70) (dec_false fact72) (dec_true fact74) (dec_false fact446) (dec_false fact77) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_true fact452) (dec_true fact454) (dec_false fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, fact105, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_true fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_true fact466) (dec_false fact467) (dec_true fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_true fact475) (dec_true fact476) (dec_false fact477)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact478, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact479, fact480, fact481, fact482, fact484, fact486, fact488, fact489, fact491, fact493, fact495, fact497, fact499, fact501, fact503, fact505, fact507, fact508, fact509, fact511, fact513, fact515, fact517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact484) (dec_false fact486) (dec_false fact488) (dec_false fact489) (dec_false fact491) (dec_false fact493) (dec_false fact495) (dec_true fact497) (dec_false fact499) (dec_true fact501) (dec_true fact503) (dec_false fact505) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact511) (dec_true fact513) (dec_true fact515) (dec_false fact517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact519, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact520, fact521, fact522, fact523, fact483, fact485, fact487, fact524, fact490, fact492, fact494, fact496, fact498, fact500, fact502, fact504, fact506, fact525, fact526, fact510, fact512, fact514, fact516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact483) (dec_false fact485) (dec_false fact487) (dec_false fact524) (dec_false fact490) (dec_false fact492) (dec_false fact494) (dec_true fact496) (dec_false fact498) (dec_true fact500) (dec_true fact502) (dec_false fact504) (dec_false fact506) (dec_false fact525) (dec_false fact526) (dec_false fact510) (dec_true fact512) (dec_true fact514) (dec_false fact516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact518, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact527, fact528, fact529, fact530, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact540, fact544, fact546, fact548, fact550, fact552, fact553, fact554, fact556, fact558, fact560, fact561⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_true fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_true fact540) (dec_false fact544) (dec_true fact546) (dec_true fact548) (dec_false fact550) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact556) (dec_true fact558) (dec_true fact560) (dec_false fact561)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact563, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_true fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_true fact575) (dec_false fact576) (dec_true fact577) (dec_true fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_true fact584) (dec_true fact585) (dec_false fact586)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact587, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_true fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_true fact608) (dec_true fact609) (dec_false fact610)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact611, realises372⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact612, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact612) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_true fact625) (dec_false fact626) (dec_false fact627) (dec_true fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_true fact633) (dec_true fact634) (dec_false fact635)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact636, realises381⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact158, fact157, fact161, fact156, fact164, fact166, fact168, fact640, fact641, fact645, fact644, fact646, fact649, fact643, fact650, fact178, fact651, fact184, fact653, fact187, fact647, fact654, fact194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact158) (dec_true fact157) (dec_true fact161) (dec_true fact156) (dec_true fact164) (dec_true fact166) (dec_true fact168) (dec_false fact640) (dec_false fact641) (dec_false fact645) (dec_false fact644) (dec_false fact646) (dec_false fact649) (dec_false fact643) (dec_false fact650) (dec_true fact178) (dec_false fact651) (dec_false fact184) (dec_false fact653) (dec_true fact187) (dec_true fact647) (dec_true fact654) (dec_false fact194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact196, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact655, fact656, fact657, fact658, fact660, fact662, fact664, fact665, fact667, fact669, fact671, fact673, fact675, fact677, fact679, fact681, fact683, fact684, fact685, fact687, fact689, fact691, fact693⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact660) (dec_false fact662) (dec_false fact664) (dec_false fact665) (dec_false fact667) (dec_false fact669) (dec_false fact671) (dec_true fact673) (dec_false fact675) (dec_true fact677) (dec_true fact679) (dec_true fact681) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_true fact687) (dec_true fact689) (dec_true fact691) (dec_false fact693)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact695, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact696, fact697, fact698, fact699, fact659, fact661, fact663, fact700, fact666, fact668, fact670, fact672, fact674, fact676, fact678, fact680, fact682, fact701, fact702, fact686, fact688, fact690, fact692⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact659) (dec_false fact661) (dec_false fact663) (dec_false fact700) (dec_false fact666) (dec_false fact668) (dec_false fact670) (dec_true fact672) (dec_false fact674) (dec_true fact676) (dec_true fact678) (dec_true fact680) (dec_false fact682) (dec_false fact701) (dec_false fact702) (dec_true fact686) (dec_true fact688) (dec_true fact690) (dec_false fact692)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact694, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_true fact714) (dec_false fact715) (dec_true fact716) (dec_true fact717) (dec_true fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_true fact722) (dec_true fact723) (dec_true fact724) (dec_false fact725)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact726, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_true fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_true fact738) (dec_false fact739) (dec_true fact740) (dec_true fact741) (dec_true fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_true fact746) (dec_true fact747) (dec_true fact748) (dec_false fact749)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact750, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact761, fact763, fact764, fact765, fact766, fact767, fact769, fact770, fact771, fact772, fact774, fact775, fact776, fact777⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_true fact759) (dec_true fact761) (dec_true fact763) (dec_true fact764) (dec_false fact765) (dec_true fact766) (dec_true fact767) (dec_true fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_true fact774) (dec_true fact775) (dec_true fact776) (dec_false fact777)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact778, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact779, Shared00.fact885, Shared00.fact866, Shared00.fact890, Shared00.fact856, Shared00.fact891, Shared00.fact879, fact780, Shared00.fact873, fact760, fact762, Shared00.fact855, Shared00.fact851, Shared00.fact867, Shared00.fact854, fact768, Shared00.fact868, Shared00.fact892, Shared00.fact858, fact773, Shared00.fact860, Shared00.fact876, Shared00.fact850⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact779) (dec_false Shared00.fact885) (dec_false Shared00.fact866) (dec_false Shared00.fact890) (dec_false Shared00.fact856) (dec_false Shared00.fact891) (dec_false Shared00.fact879) (dec_true fact780) (dec_true Shared00.fact873) (dec_true fact760) (dec_true fact762) (dec_true Shared00.fact855) (dec_false Shared00.fact851) (dec_true Shared00.fact867) (dec_true Shared00.fact854) (dec_true fact768) (dec_false Shared00.fact868) (dec_false Shared00.fact892) (dec_false Shared00.fact858) (dec_true fact773) (dec_true Shared00.fact860) (dec_true Shared00.fact876) (dec_false Shared00.fact850)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared00.fact880, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact781, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact781) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_true fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_true fact793) (dec_true fact794) (dec_true fact795) (dec_true fact796) (dec_true fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_true fact802) (dec_true fact803) (dec_false fact804)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact805, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact806, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact806) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_true fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_true fact818) (dec_true fact819) (dec_true fact820) (dec_true fact821) (dec_true fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_true fact826) (dec_true fact827) (dec_true fact828) (dec_false fact829)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact830, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact831, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact831) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_true fact841) (dec_true fact842) (dec_true fact843) (dec_true fact844) (dec_true fact845) (dec_true fact846) (dec_true fact847) (dec_true fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_true fact852) (dec_true fact853) (dec_true fact854) (dec_false fact855)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact856, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact857, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact857) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_true fact865) (dec_true fact866) (dec_true fact867) (dec_true fact868) (dec_true fact869) (dec_true fact870) (dec_true fact871) (dec_true fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877) (dec_true fact878) (dec_true fact879) (dec_false fact880)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact881, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact882, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact882) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_true fact895) (dec_false fact896) (dec_true fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact907, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact908, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false fact908) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_true fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_true fact921) (dec_false fact922) (dec_true fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_true fact932)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact933, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact934, fact935, fact936, fact937, fact938, fact940, fact939, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_true fact938) (dec_true fact940) (dec_true fact939) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_true fact945) (dec_false fact946) (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_true fact956)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact957, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact958, fact960, fact961, fact962, fact964, fact967, fact966, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact986⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact958) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_true fact964) (dec_true fact967) (dec_true fact966) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_true fact972) (dec_true fact973) (dec_true fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_true fact986)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact987, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact988, fact989, fact990, fact991, fact992, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_true fact992) (dec_true fact994) (dec_true fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_true fact1000) (dec_true fact1001) (dec_true fact1002) (dec_false fact1003) (dec_true fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_true fact1012)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact1013, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨fact29, fact28, fact52, fact1014, fact963, fact993, fact965, fact47, fact49, fact60, fact62, fact69, fact66, fact68, fact59, fact1004, fact82, fact58, fact86, fact91, fact96, fact99, fact985⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true fact29) (dec_true fact28) (dec_true fact52) (dec_true fact1014) (dec_true fact963) (dec_true fact993) (dec_true fact965) (dec_false fact47) (dec_false fact49) (dec_false fact60) (dec_false fact62) (dec_true fact69) (dec_true fact66) (dec_true fact68) (dec_false fact59) (dec_true fact1004) (dec_false fact82) (dec_false fact58) (dec_false fact86) (dec_false fact91) (dec_false fact96) (dec_false fact99) (dec_true fact985)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact104, realises629⟩
-- 00000000000101000000101: closed-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness756 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises756 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  Core.mk_realises 5253120 (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026) (dec_false fact1027) (dec_true fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_true fact1035) (dec_false fact1036) (dec_true fact1037)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow756 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1038, realises756⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1039, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact1039) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_true fact1051) (dec_false fact1052) (dec_true fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_true fact1060) (dec_false fact1061) (dec_true fact1062)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1063, realises759⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1064, fact1065, fact1066, fact1067, fact1068, fact1070, fact1069, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068) (dec_true fact1070) (dec_true fact1069) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_true fact1075) (dec_false fact1076) (dec_true fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_true fact1084) (dec_false fact1085) (dec_true fact1086)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1087, realises761⟩
-- 00000000000111000000101: closed-extension(open-extension(sum(long-ray, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness768 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1088, fact1090, fact1092, fact1096, fact1089, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1091, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises768 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  Core.mk_realises 5257216 (dec_false fact1088) (dec_false fact1090) (dec_false fact1092) (dec_false fact1096) (dec_false fact1089) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_true fact1103) (dec_true fact1104) (dec_true fact1105) (dec_false fact1106) (dec_false fact1091) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_true fact1111) (dec_false fact1112) (dec_true fact1113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow768 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1114, realises768⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_true fact1126) (dec_false fact1127) (dec_true fact1128) (dec_false fact1129) (dec_true fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_true fact1135) (dec_false fact1136) (dec_true fact1137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1138, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1139, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact1139) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_true fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_true fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1154) (dec_true fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_true fact1160) (dec_false fact1161) (dec_true fact1162)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1163, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_true fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_true fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_true fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_true fact1184) (dec_false fact1185) (dec_true fact1186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1187, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_true fact1193) (dec_true fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_true fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_false fact1209) (dec_true fact1210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1211, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_true fact1217) (dec_true fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_true fact1223) (dec_false fact1224) (dec_true fact1225) (dec_false fact1226) (dec_true fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_true fact1234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1235, realises830⟩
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
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_true fact1240) (dec_true fact1241) (dec_true fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_true fact1247) (dec_true fact1248) (dec_true fact1249) (dec_false fact1250) (dec_true fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256) (dec_false fact1257) (dec_true fact1258)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1259, realises842⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_true fact1264) (dec_true fact1265) (dec_true fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_true fact1281) (dec_true fact1282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1283, realises892⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1284, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1284) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_true fact1291) (dec_true fact1292) (dec_true fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_true fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_true fact1307) (dec_true fact1308) (dec_true fact1309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1310, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1311, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1311) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_true fact1323) (dec_false fact1324) (dec_true fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1332) (dec_true fact1333) (dec_true fact1334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1335, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1336, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1336) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_true fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_false fact1349) (dec_true fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_true fact1357) (dec_true fact1358) (dec_true fact1359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1360, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1361, fact1362, fact1363, fact1364, fact1365, fact1367, fact1366, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_true fact1367) (dec_true fact1366) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_true fact1372) (dec_false fact1373) (dec_true fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_true fact1382) (dec_true fact1383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1384, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_true fact1389) (dec_true fact1390) (dec_true fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_true fact1396) (dec_false fact1397) (dec_true fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_true fact1405) (dec_true fact1406) (dec_true fact1407)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1408, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared01.fact243, Shared01.fact242, Shared01.fact258, Shared01.fact262, Shared01.fact255, fact5, Shared01.fact260, Shared01.fact239, Shared01.fact259, Shared01.fact238, Shared01.fact244, Shared01.fact252, Shared01.fact248, Shared01.fact251, Shared01.fact237, Shared01.fact245, Shared01.fact256, Shared01.fact263, Shared01.fact257, Shared01.fact254, fact451, fact453, Shared01.fact241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared01.fact243) (dec_true Shared01.fact242) (dec_false Shared01.fact258) (dec_false Shared01.fact262) (dec_true Shared01.fact255) (dec_true fact5) (dec_true Shared01.fact260) (dec_false Shared01.fact239) (dec_false Shared01.fact259) (dec_false Shared01.fact238) (dec_false Shared01.fact244) (dec_true Shared01.fact252) (dec_false Shared01.fact248) (dec_true Shared01.fact251) (dec_false Shared01.fact237) (dec_false Shared01.fact245) (dec_false Shared01.fact256) (dec_false Shared01.fact263) (dec_false Shared01.fact257) (dec_false Shared01.fact254) (dec_true fact451) (dec_true fact453) (dec_true Shared01.fact241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared01.fact261, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1409, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1409) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_false fact1424) (dec_true fact1425) (dec_true fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_true fact1433) (dec_true fact1434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1435, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1436, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1436) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_false fact1449) (dec_true fact1450) (dec_true fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_true fact1457) (dec_true fact1458) (dec_true fact1459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1460, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1461, fact1462, fact1463, fact1464, fact1465, fact1468, fact1469, fact1470, fact1472, fact1474, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_true fact1468) (dec_true fact1469) (dec_false fact1470) (dec_false fact1472) (dec_false fact1474) (dec_false fact1476) (dec_true fact1477) (dec_false fact1478) (dec_true fact1479) (dec_true fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_true fact1486) (dec_true fact1487) (dec_true fact1489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1490, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1491, fact1492, fact1493, fact1494, fact531, fact1467, fact1466, fact1495, fact1471, fact1473, fact1475, fact539, fact543, fact545, fact547, fact549, fact551, fact1496, fact1497, fact555, fact557, fact559, fact1488⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_true fact531) (dec_true fact1467) (dec_true fact1466) (dec_false fact1495) (dec_false fact1471) (dec_false fact1473) (dec_false fact1475) (dec_true fact539) (dec_false fact543) (dec_true fact545) (dec_true fact547) (dec_false fact549) (dec_false fact551) (dec_false fact1496) (dec_false fact1497) (dec_false fact555) (dec_true fact557) (dec_true fact559) (dec_true fact1488)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact562, realises932⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1498, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1498) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_true fact1510) (dec_false fact1511) (dec_true fact1512) (dec_true fact1513) (dec_true fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_true fact1518) (dec_true fact1519) (dec_true fact1520) (dec_true fact1521)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1522, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1523, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1523) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_true fact1535) (dec_false fact1536) (dec_true fact1537) (dec_true fact1538) (dec_true fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_true fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1547, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_true fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_true fact1559) (dec_false fact1560) (dec_true fact1561) (dec_true fact1562) (dec_true fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_true fact1567) (dec_true fact1568) (dec_true fact1569) (dec_true fact1570)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1571, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_true fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1583) (dec_false fact1584) (dec_true fact1585) (dec_true fact1586) (dec_true fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_true fact1591) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1595, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared02.fact1009, Shared02.fact1011, Shared02.fact1005, Shared02.fact1012, fact1596, fact1597, fact1598, Shared02.fact992, fact1599, Shared02.fact993, Shared02.fact994, Shared02.fact999, Shared02.fact997, Shared02.fact1006, Shared02.fact998, Shared02.fact996, Shared02.fact1007, Shared02.fact1013, Shared02.fact1001, Shared02.fact1000, Shared02.fact1004, Shared02.fact1008, fact1600⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared02.fact1009) (dec_false Shared02.fact1011) (dec_false Shared02.fact1005) (dec_false Shared02.fact1012) (dec_true fact1596) (dec_true fact1597) (dec_true fact1598) (dec_false Shared02.fact992) (dec_true fact1599) (dec_true Shared02.fact993) (dec_true Shared02.fact994) (dec_true Shared02.fact999) (dec_false Shared02.fact997) (dec_true Shared02.fact1006) (dec_true Shared02.fact998) (dec_true Shared02.fact996) (dec_false Shared02.fact1007) (dec_false Shared02.fact1013) (dec_false Shared02.fact1001) (dec_true Shared02.fact1000) (dec_true Shared02.fact1004) (dec_true Shared02.fact1008) (dec_true fact1600)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared02.fact1010, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared02.fact338, Shared03.fact929, Shared03.fact910, Shared03.fact934, Shared03.fact916, Shared02.fact342, Shared02.fact336, Shared03.fact889, Shared03.fact917, Shared03.fact890, Shared03.fact915, Shared03.fact896, Shared03.fact887, Shared03.fact895, Shared03.fact891, Shared02.fact321, Shared03.fact913, Shared03.fact909, Shared03.fact900, Shared03.fact920, Shared03.fact902, Shared03.fact921, Shared03.fact881⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared02.fact338) (dec_false Shared03.fact929) (dec_false Shared03.fact910) (dec_false Shared03.fact934) (dec_true Shared03.fact916) (dec_true Shared02.fact342) (dec_true Shared02.fact336) (dec_true Shared03.fact889) (dec_true Shared03.fact917) (dec_true Shared03.fact890) (dec_true Shared03.fact915) (dec_true Shared03.fact896) (dec_false Shared03.fact887) (dec_true Shared03.fact895) (dec_true Shared03.fact891) (dec_true Shared02.fact321) (dec_false Shared03.fact913) (dec_false Shared03.fact909) (dec_false Shared03.fact900) (dec_true Shared03.fact920) (dec_true Shared03.fact902) (dec_true Shared03.fact921) (dec_true Shared03.fact881)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact924, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1601, fact1602, fact1604, fact1608, fact1609, fact1603, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1601) (dec_false fact1602) (dec_false fact1604) (dec_false fact1608) (dec_true fact1609) (dec_false fact1603) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_true fact1615) (dec_true fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619) (dec_false fact1620) (dec_false fact1623) (dec_false fact1624) (dec_true fact1625) (dec_true fact1626) (dec_true fact1627) (dec_true fact1628)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1629, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1630, fact1642, fact1644, fact1647, fact1648, fact1643, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1630) (dec_false fact1642) (dec_false fact1644) (dec_false fact1647) (dec_true fact1648) (dec_false fact1643) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_true fact1654) (dec_true fact1655) (dec_true fact1656) (dec_true fact1657) (dec_true fact1658) (dec_false fact1659) (dec_false fact1661) (dec_false fact1662) (dec_true fact1663) (dec_true fact1664) (dec_true fact1665) (dec_true fact1666)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1667, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1668, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1668) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_true fact1673) (dec_true fact1674) (dec_true fact1675) (dec_false fact1676) (dec_true fact1677) (dec_true fact1678) (dec_true fact1679) (dec_true fact1680) (dec_true fact1681) (dec_true fact1682) (dec_true fact1683) (dec_true fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_true fact1688) (dec_true fact1689) (dec_true fact1690) (dec_true fact1691)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1692, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_true fact1697) (dec_true fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701) (dec_true fact1702) (dec_true fact1703) (dec_true fact1704) (dec_true fact1705) (dec_true fact1706) (dec_true fact1707) (dec_true fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_true fact1712) (dec_true fact1713) (dec_true fact1714) (dec_true fact1715)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1716, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
