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
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))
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
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))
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
private noncomputable abbrev sp39 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp40 := (TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp41 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp42 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp44 := (OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp45 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp46 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp48 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp49 := (TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp50 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp51 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev sp53 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp55 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp56 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp57 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp58 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp60 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp61 := TopologyByExample.ClosedExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp63 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp64 := (TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp65 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp66 := TopologyByExample.LineWithOrigins Bool
private theorem fact0 : TopologyByExample.TDSpace (sp11) :=
  propLogic69 _ _ _ Shared03.fact176 Shared01.fact323 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp11)) :=
  propLogic41 _ _ _ Shared01.fact300 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic49 _ _ _ Shared03.fact191 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp11)) :=
  propLogic49 _ _ _ Shared03.fact195 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp11) :=
  propLogic69 _ _ _ Shared03.fact188 Shared01.fact291 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic2 _ _ Shared03.fact193 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp66)))
private theorem fact6 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic69 _ _ _ fact5 Shared01.fact327 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic41 _ _ _ Shared01.fact322 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic49 _ _ _ Shared03.fact172 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic49 _ _ _ Shared03.fact192 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic49 _ _ _ Shared03.fact171 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic49 _ _ _ Shared03.fact177 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic41 _ _ _ Shared01.fact288 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(CompactSpace (sp11)) :=
  propLogic49 _ _ _ Shared03.fact181 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic41 _ _ _ Shared01.fact303 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(PrespectralSpace (sp11)) :=
  propLogic49 _ _ _ Shared03.fact170 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic49 _ _ _ Shared03.fact178 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic49 _ _ _ Shared03.fact189 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic49 _ _ _ Shared03.fact196 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Finite (sp11)) :=
  propLogic49 _ _ _ Shared03.fact190 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(Countable (sp11)) :=
  propLogic49 _ _ _ Shared03.fact187 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(FirstCountableTopology (sp11)) :=
  propLogic41 _ _ _ Shared01.fact297 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(SecondCountableTopology (sp11)) :=
  propLogic41 _ _ _ Shared01.fact320 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : ¬(BaireSpace (sp11)) :=
  propLogic41 _ _ _ Shared01.fact272 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact24 : T0Space (sp11) :=
  propLogic69 _ _ _ Shared03.fact194 Shared01.fact325 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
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
    have h55 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact25 h56
    exact h55
private theorem fact27 : T1Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact28 : T1Space (sp65) :=
  propLogic15 _ _ fact27 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact29 : TopologyByExample.TDSpace (sp65) :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp65)))
private theorem fact30 : TopologyByExample.TDSpace (sp50) :=
  propLogic46 _ _ _ Shared03.fact176 Shared02.fact149 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact31 : TopologyByExample.TDSpace (sp24) :=
  propLogic70 _ _ _ fact29 fact30 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition32 : Nonempty (sp66) := by
  have h66 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h66
  have h67 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h66
    exact (inferInstance))
  let : Nonempty Bool := h67
  have h65 : Nonempty (sp66) := (by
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
private theorem fact34 : ¬(T1Space (sp50)) :=
  have _h68 : Nonempty (sp66) := condition32
  have _h70 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic41 _ _ _ Shared02.fact150 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact35 : ¬(T1Space (sp24)) :=
  propLogic61 _ _ _ fact34 («conditional_rule.sum-t1» (X := (sp65)) (Y := (sp50)))
private theorem fact36 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h75 : Nonempty (sp66) := condition32
  have _h76 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic51 _ _ _ Shared03.fact191 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact37 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic61 _ _ _ fact36 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (sp50)))
private theorem fact38 : ¬(T2Space (sp50)) :=
  have _h81 : Nonempty (sp66) := condition32
  have _h82 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic49 _ _ _ Shared03.fact195 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact39 : ¬(T2Space (sp24)) :=
  propLogic61 _ _ _ fact38 («conditional_rule.sum-t2» (X := (sp65)) (Y := (sp50)))
private theorem fact40 : ¬(TopologyByExample.DSpace (sp50)) :=
  have _h87 : Nonempty (sp66) := condition32
  have _h88 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic41 _ _ _ Shared03.fact909 («conditional_rule.product-d-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact41 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic61 _ _ _ fact40 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (sp50)))
private theorem fact42 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  have _h93 : Nonempty (sp66) := condition32
  have _h94 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic48 _ _ _ _ _ Shared03.fact920 («conditional_rule.product-well-filtered-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact43 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic61 _ _ _ fact42 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (sp50)))
private theorem fact44 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  have _h99 : Nonempty (sp66) := condition32
  have _h100 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic41 _ _ _ Shared03.fact921 («conditional_rule.product-sober» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact45 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic61 _ _ _ fact44 («conditional_rule.sum-sober» (X := (sp65)) (Y := (sp50)))
private theorem fact46 : ¬(LocallyPathConnectedSpace (sp65)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact47 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp65)))
private theorem fact48 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic58 _ _ _ fact47 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (sp50)))
private theorem fact49 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic11 _ _ _ fact29 fact47 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp65)))
private theorem fact50 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic58 _ _ _ fact49 («conditional_rule.sum-scott» (X := (sp65)) (Y := (sp50)))
private theorem fact51 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact52 : TopologyByExample.KCSpace (sp65) :=
  propLogic38 _ _ _ _ _ _ _ _ _ _ fact26 fact51 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact53 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact54 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact55 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact56 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact57 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic18 _ _ _ fact54 fact56 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact58 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic12 _ _ fact57 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact59 : ¬(PrespectralSpace (sp65)) :=
  propLogic6 _ _ _ fact52 fact58 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp65)))
private theorem fact60 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp65)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic58 _ _ _ fact60 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (sp50)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic11 _ _ _ fact29 fact47 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp65)))
private theorem fact63 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic58 _ _ _ fact62 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (sp50)))
private theorem fact64 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
private theorem fact65 : RegularSpace (sp65) :=
  propLogic100 _ _ _ _ fact26 fact64 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
private theorem fact66 : CompactSpace (sp65) :=
  propLogic14 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact67 : WeaklyLocallyCompactSpace (sp65) :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp65)))
private theorem fact68 : LocallyCompactSpace (sp65) :=
  propLogic46 _ _ _ fact65 fact67 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp65)))
private theorem fact69 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp65)))
private theorem fact70 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic46 _ _ _ Shared03.fact185 Shared03.fact907 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact71 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic70 _ _ _ fact69 fact70 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact72 : ¬(CompactSpace (sp50)) :=
  have _h147 : Nonempty (sp66) := condition32
  have _h148 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic49 _ _ _ Shared03.fact181 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact73 : ¬(CompactSpace (sp24)) :=
  propLogic61 _ _ _ fact72 («conditional_rule.sum-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact74 : LocallyCompactSpace (sp50) :=
  propLogic46 _ _ _ Shared03.fact184 Shared03.fact906 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact75 : LocallyCompactSpace (sp24) :=
  propLogic70 _ _ _ fact68 fact74 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact76 : ¬(PrespectralSpace (sp24)) :=
  propLogic58 _ _ _ fact59 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (sp50)))
private theorem fact77 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h159 : Nonempty (sp66) := condition32
  have _h160 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic71 _ _ _ _ _ Shared03.fact178 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact78 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic61 _ _ _ fact77 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (sp50)))
private theorem fact79 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact80 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact81 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact82 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic12 _ _ fact81 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact83 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic58 _ _ _ fact82 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (sp50)))
private theorem fact84 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic58 _ _ _ fact58 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (sp50)))
private theorem fact85 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact86 : ¬(Finite (sp65)) :=
  propLogic13 _ _ fact85 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact87 : ¬(Finite (sp24)) :=
  propLogic58 _ _ _ fact86 («conditional_rule.sum-finite» (X := (sp65)) (Y := (sp50)))
private theorem fact88 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact89 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact90 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact91 : ¬(Countable (sp65)) :=
  propLogic13 _ _ fact90 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact92 : ¬(Countable (sp24)) :=
  propLogic58 _ _ _ fact91 («conditional_rule.sum-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact93 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact94 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact95 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic31 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact96 : ¬(FirstCountableTopology (sp65)) :=
  propLogic115 _ _ _ fact27 fact95 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact97 : ¬(FirstCountableTopology (sp24)) :=
  propLogic58 _ _ _ fact96 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact98 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact99 : ¬(SecondCountableTopology (sp65)) :=
  propLogic12 _ _ fact98 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact100 : ¬(SecondCountableTopology (sp24)) :=
  propLogic58 _ _ _ fact99 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact101 : ¬(BaireSpace (sp50)) :=
  have _h201 : Nonempty (sp66) := condition32
  have _h202 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic81 _ _ _ _ _ _ _ Shared03.fact894 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact102 : ¬(BaireSpace (sp24)) :=
  propLogic61 _ _ _ fact101 («conditional_rule.sum-baire» (X := (sp65)) (Y := (sp50)))
private theorem fact103 : T0Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact104 : T0Space (sp65) :=
  propLogic15 _ _ fact103 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact105 : T0Space (sp50) :=
  propLogic46 _ _ _ Shared03.fact194 Shared03.fact919 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact106 : T0Space (sp24) :=
  propLogic70 _ _ _ fact104 fact105 («conditional_rule.sum-t0» (X := (sp65)) (Y := (sp50)))
private theorem fact107 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic84 _ _ _ Shared03.fact733 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact108 : ¬(T1Space (sp20)) :=
  propLogic84 _ _ _ Shared03.fact737 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition109 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h220 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h220
private theorem fact110 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h219 : Nonempty (sp66) := condition32
  have _h221 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic64 _ _ _ Shared02.fact508 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic85 _ _ _ fact110 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact112 : ¬(T2Space (sp42)) :=
  have _h226 : Nonempty (sp66) := condition32
  have _h227 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic61 _ _ _ Shared02.fact532 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact113 : ¬(T2Space (sp20)) :=
  propLogic85 _ _ _ fact112 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact114 : TopologyByExample.DSpace (sp42) :=
  propLogic60 _ _ _ Shared03.fact188 Shared03.fact302 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact115 : TopologyByExample.DSpace (sp20) :=
  propLogic86 _ _ _ Shared03.fact726 fact114 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact116 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  have _h236 : Nonempty (sp66) := condition32
  have _h237 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic66 _ _ _ _ _ Shared03.fact314 («conditional_rule.product-well-filtered-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact117 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic85 _ _ _ fact116 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact118 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  have _h242 : Nonempty (sp66) := condition32
  have _h243 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic61 _ _ _ Shared03.fact315 («conditional_rule.product-sober» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact119 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic85 _ _ _ fact118 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact120 : ¬(AlexandrovDiscrete (sp42)) :=
  have _h248 : Nonempty (sp66) := condition32
  have _h249 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic61 _ _ _ Shared03.fact285 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact121 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic85 _ _ _ fact120 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact122 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  have _h254 : Nonempty (sp66) := condition32
  have _h255 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic66 _ _ _ _ _ Shared03.fact310 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact123 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic85 _ _ _ fact122 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact124 : ¬(TopologyByExample.BSpace (sp42)) :=
  have _h260 : Nonempty (sp66) := condition32
  have _h261 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic61 _ _ _ Shared03.fact288 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic85 _ _ _ fact124 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact126 : ¬(TopologyByExample.CSpace (sp42)) :=
  have _h266 : Nonempty (sp66) := condition32
  have _h267 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic61 _ _ _ Shared03.fact287 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact127 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic85 _ _ _ fact126 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact128 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic60 _ _ _ Shared03.fact185 Shared03.fact299 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact129 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic86 _ _ _ Shared02.fact460 fact128 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact130 : ¬(CompactSpace (sp42)) :=
  have _h276 : Nonempty (sp66) := condition32
  have _h277 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic58 _ _ _ Shared03.fact181 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : ¬(CompactSpace (sp20)) :=
  propLogic85 _ _ _ fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact132 : LocallyCompactSpace (sp42) :=
  propLogic60 _ _ _ Shared03.fact184 Shared03.fact298 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact133 : LocallyCompactSpace (sp20) :=
  propLogic86 _ _ _ Shared03.fact713 fact132 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact134 : ¬(PrespectralSpace (sp42)) :=
  have _h286 : Nonempty (sp66) := condition32
  have _h287 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic58 _ _ _ Shared03.fact170 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(PrespectralSpace (sp20)) :=
  propLogic85 _ _ _ fact134 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact136 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  have _h292 : Nonempty (sp66) := condition32
  have _h293 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic63 _ _ _ _ _ Shared03.fact178 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic85 _ _ _ fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  have _h298 : Nonempty (sp66) := condition32
  have _h299 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic58 _ _ _ Shared03.fact189 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic85 _ _ _ fact138 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h304 : Nonempty (sp66) := condition32
  have _h305 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic61 _ _ _ Shared02.fact536 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic85 _ _ _ fact140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact142 : ¬(Finite (sp42)) :=
  have _h310 : Nonempty (sp66) := condition32
  have _h311 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic61 _ _ _ Shared03.fact304 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact143 : ¬(Finite (sp20)) :=
  propLogic85 _ _ _ fact142 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact144 : ¬(Countable (sp42)) :=
  have _h316 : Nonempty (sp66) := condition32
  have _h317 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic58 _ _ _ Shared03.fact187 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : ¬(Countable (sp20)) :=
  propLogic85 _ _ _ fact144 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact146 : ¬(FirstCountableTopology (sp42)) :=
  have _h322 : Nonempty (sp66) := condition32
  propLogic12 _ _ Shared03.fact284 («conditional_rule.product-first-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : ¬(FirstCountableTopology (sp20)) :=
  propLogic85 _ _ _ fact146 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact148 : ¬(SecondCountableTopology (sp42)) :=
  have _h327 : Nonempty (sp66) := condition32
  propLogic12 _ _ Shared03.fact312 («conditional_rule.product-second-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(SecondCountableTopology (sp20)) :=
  propLogic85 _ _ _ fact148 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact150 : ¬(BaireSpace (sp42)) :=
  have _h332 : Nonempty (sp66) := condition32
  have _h333 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic62 _ _ _ _ _ _ _ Shared03.fact290 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : ¬(BaireSpace (sp20)) :=
  propLogic85 _ _ _ fact150 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact152 : T0Space (sp42) :=
  propLogic60 _ _ _ Shared03.fact194 Shared03.fact319 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact153 : T0Space (sp20) :=
  propLogic86 _ _ _ Shared03.fact725 fact152 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact154 : TopologyByExample.TDSpace (sp42) :=
  propLogic60 _ _ _ Shared03.fact176 Shared03.fact317 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact155 : T1Space (sp42) :=
  propLogic60 _ _ _ Shared03.fact175 Shared03.fact301 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact157 : T1Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact158 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact159 : TopologyByExample.TDSpace (sp60) :=
  propLogic69 _ _ _ Shared00.fact53 fact158 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact160 : T1Space (sp60) :=
  propLogic69 _ _ _ Shared00.fact49 fact157 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact161 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact162 : TopologyByExample.KCSpace (sp60) :=
  propLogic69 _ _ _ Shared00.fact39 fact161 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact163 : T2Space (sp60) :=
  propLogic69 _ _ _ Shared00.fact38 fact156 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact164 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact165 : TopologyByExample.DSpace (sp60) :=
  propLogic69 _ _ _ Shared00.fact50 fact164 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact166 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic2 _ _ fact161 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact167 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic69 _ _ _ Shared00.fact55 fact166 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact168 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact169 : TopologyByExample.SoberSpace (sp60) :=
  propLogic69 _ _ _ Shared00.fact47 fact168 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact170 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic49 _ _ _ Shared00.fact28 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact171 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic49 _ _ _ Shared00.fact54 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact172 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic49 _ _ _ Shared00.fact32 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact173 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic49 _ _ _ Shared00.fact31 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact174 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic49 _ _ _ Shared00.fact48 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact175 : ¬(CompactSpace (sp60)) :=
  propLogic49 _ _ _ Shared00.fact44 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact176 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic49 _ _ _ Shared00.fact45 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact177 : ¬(PrespectralSpace (sp60)) :=
  propLogic49 _ _ _ Shared00.fact46 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact178 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact179 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic69 _ _ _ Shared00.fact40 fact178 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact180 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic49 _ _ _ Shared00.fact52 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact181 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact182 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact183 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact184 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact183 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact185 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic41 _ _ _ fact184 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact186 : ¬(Finite (sp60)) :=
  propLogic49 _ _ _ Shared00.fact51 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact187 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact188 : Countable (sp60) :=
  propLogic69 _ _ _ Shared00.fact29 fact187 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact189 : ¬(FirstCountableTopology (sp60)) :=
  propLogic49 _ _ _ Shared00.fact27 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact190 : ¬(SecondCountableTopology (sp60)) :=
  propLogic49 _ _ _ Shared00.fact30 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact191 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact192 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic43 _ _ _ _ fact187 fact157 fact191 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition193 : Nonempty TopologyByExample.KirchSpace := by
  have h412 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h412
private theorem fact194 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h413 : Nonempty TopologyByExample.KirchSpace := condition193
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact195 : ¬(BaireSpace (sp60)) :=
  propLogic41 _ _ _ fact194 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact196 : T0Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact197 : T0Space (sp60) :=
  propLogic69 _ _ _ Shared00.fact36 fact196 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact198 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h421 : Nonempty (sp66) := condition32
  have _h422 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic49 _ _ _ Shared03.fact172 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact199 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h425 : Nonempty (sp66) := condition32
  have _h426 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic50 _ _ _ _ _ Shared03.fact192 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact200 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h429 : Nonempty (sp66) := condition32
  have _h430 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic49 _ _ _ Shared03.fact171 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact201 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h433 : Nonempty (sp66) := condition32
  have _h434 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic49 _ _ _ Shared03.fact177 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact202 : ¬(PrespectralSpace (sp50)) :=
  have _h437 : Nonempty (sp66) := condition32
  have _h438 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic49 _ _ _ Shared03.fact170 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact203 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h441 : Nonempty (sp66) := condition32
  have _h442 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic49 _ _ _ Shared03.fact189 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact204 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h445 : Nonempty (sp66) := condition32
  have _h446 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic49 _ _ _ Shared03.fact196 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact205 : ¬(Finite (sp50)) :=
  have _h449 : Nonempty (sp66) := condition32
  have _h450 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic49 _ _ _ Shared03.fact190 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact206 : ¬(Countable (sp50)) :=
  have _h453 : Nonempty (sp66) := condition32
  have _h454 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic49 _ _ _ Shared03.fact187 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact207 : FirstCountableTopology (sp66) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact208 : FirstCountableTopology (sp50) :=
  propLogic46 _ _ _ fact207 Shared03.fact911 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact209 : SecondCountableTopology (sp66) :=
  have h461 : Finite Bool := inferInstance
  let : Finite Bool := h461
  have h462 : Countable Bool := (by
    let I := Bool
    let h_finite := h461
    exact (inferInstance))
  let : Countable Bool := h462
  (by
    let I := Bool
    let h_finite := h461
    let h_countable := h462
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact210 : SecondCountableTopology (sp50) :=
  propLogic46 _ _ _ fact209 Shared03.fact917 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact211 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic85 _ _ _ Shared01.fact514 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact212 : ¬(T1Space (sp32)) :=
  propLogic85 _ _ _ Shared01.fact516 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact213 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic84 _ _ _ Shared03.fact191 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact214 : ¬(T2Space (sp32)) :=
  propLogic84 _ _ _ Shared03.fact195 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact215 : TopologyByExample.DSpace (sp32) :=
  propLogic86 _ _ _ Shared03.fact188 Shared01.fact506 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact216 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic85 _ _ _ Shared01.fact518 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact217 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic85 _ _ _ Shared01.fact513 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact218 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic84 _ _ _ Shared03.fact172 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact219 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic84 _ _ _ Shared03.fact192 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact220 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic84 _ _ _ Shared03.fact171 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact221 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic84 _ _ _ Shared03.fact177 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact222 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic86 _ _ _ Shared03.fact185 Shared01.fact504 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact223 : ¬(CompactSpace (sp32)) :=
  propLogic84 _ _ _ Shared03.fact181 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact224 : LocallyCompactSpace (sp32) :=
  propLogic86 _ _ _ Shared03.fact184 Shared01.fact510 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact225 : ¬(PrespectralSpace (sp32)) :=
  propLogic84 _ _ _ Shared03.fact170 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact226 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic84 _ _ _ Shared03.fact178 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact227 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic84 _ _ _ Shared03.fact189 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact228 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic84 _ _ _ Shared03.fact196 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact229 : ¬(Finite (sp32)) :=
  propLogic84 _ _ _ Shared03.fact190 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact230 : ¬(Countable (sp32)) :=
  propLogic84 _ _ _ Shared03.fact187 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact231 : FirstCountableTopology (sp32) :=
  propLogic86 _ _ _ fact207 Shared01.fact508 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact232 : SecondCountableTopology (sp32) :=
  propLogic86 _ _ _ fact209 Shared01.fact512 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact233 : ¬(BaireSpace (sp32)) :=
  propLogic85 _ _ _ Shared01.fact498 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact234 : T0Space (sp32) :=
  propLogic86 _ _ _ Shared03.fact194 Shared01.fact515 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact235 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic84 _ _ _ Shared03.fact352 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact236 : ¬(T1Space (sp6)) :=
  propLogic84 _ _ _ Shared03.fact680 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact237 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic84 _ _ _ Shared03.fact667 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact238 : ¬(T2Space (sp6)) :=
  propLogic84 _ _ _ Shared03.fact682 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact239 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic85 _ _ _ Shared02.fact309 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact240 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic85 _ _ _ fact239 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact241 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic85 _ _ _ Shared02.fact331 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact242 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic85 _ _ _ fact241 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact243 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic85 _ _ _ Shared02.fact323 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact244 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic85 _ _ _ fact243 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact245 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic84 _ _ _ Shared03.fact353 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact246 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic85 _ _ _ Shared02.fact321 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact247 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic85 _ _ _ fact246 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact248 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic85 _ _ _ Shared02.fact295 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact249 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic85 _ _ _ fact248 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact250 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic85 _ _ _ Shared02.fact297 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact251 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic85 _ _ _ fact250 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact252 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic86 _ _ _ Shared03.fact147 Shared02.fact306 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact253 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic86 _ _ _ Shared03.fact382 fact252 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact254 : ¬(CompactSpace (sp27)) :=
  propLogic84 _ _ _ Shared03.fact143 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact255 : ¬(CompactSpace (sp6)) :=
  propLogic85 _ _ _ fact254 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact256 : LocallyCompactSpace (sp27) :=
  propLogic86 _ _ _ Shared03.fact146 Shared02.fact317 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact257 : LocallyCompactSpace (sp6) :=
  propLogic86 _ _ _ Shared03.fact363 fact256 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact258 : PrespectralSpace (sp27) :=
  propLogic86 _ _ _ Shared03.fact144 Shared02.fact303 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact259 : PrespectralSpace (sp6) :=
  propLogic86 _ _ _ Shared03.fact378 fact258 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact260 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic85 _ _ _ Shared02.fact299 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact261 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic85 _ _ _ fact260 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact262 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic84 _ _ _ Shared03.fact156 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact263 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic85 _ _ _ fact262 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact264 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic84 _ _ _ Shared03.fact686 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact265 : ¬(Finite (sp6)) :=
  propLogic84 _ _ _ Shared03.fact663 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact266 : ¬(Countable (sp27)) :=
  propLogic85 _ _ _ Shared02.fact308 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact267 : ¬(Countable (sp6)) :=
  propLogic85 _ _ _ fact266 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact268 : FirstCountableTopology (sp27) :=
  propLogic86 _ _ _ Shared03.fact151 Shared02.fact314 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact269 : FirstCountableTopology (sp6) :=
  propLogic86 _ _ _ Shared03.fact395 fact268 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact270 : SecondCountableTopology (sp27) :=
  propLogic86 _ _ _ Shared03.fact161 Shared02.fact322 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact271 : SecondCountableTopology (sp6) :=
  propLogic86 _ _ _ Shared03.fact394 fact270 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact272 : ¬(BaireSpace (sp27)) :=
  propLogic85 _ _ _ Shared02.fact296 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact273 : ¬(BaireSpace (sp6)) :=
  propLogic85 _ _ _ fact272 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact274 : T0Space (sp27) :=
  propLogic86 _ _ _ Shared03.fact164 Shared02.fact327 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact275 : T0Space (sp6) :=
  propLogic86 _ _ _ Shared03.fact351 fact274 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact276 : TopologyByExample.TDSpace (sp27) :=
  propLogic86 _ _ _ Shared03.fact165 Shared02.fact325 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact277 : ¬(T1Space (sp27)) :=
  propLogic84 _ _ _ Shared03.fact167 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact278 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic84 _ _ _ Shared03.fact155 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact279 : ¬(T2Space (sp27)) :=
  propLogic84 _ _ _ Shared03.fact168 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact280 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic85 _ _ _ Shared02.fact292 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact281 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic84 _ _ _ Shared03.fact154 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact282 : ¬(Finite (sp27)) :=
  propLogic84 _ _ _ Shared03.fact150 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact283 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic49 _ _ _ Shared01.fact514 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact284 : ¬(T1Space (sp9)) :=
  propLogic49 _ _ _ Shared01.fact516 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact285 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic49 _ _ _ Shared01.fact509 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact286 : ¬(T2Space (sp9)) :=
  propLogic49 _ _ _ Shared01.fact517 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact287 : TopologyByExample.DSpace (sp49) :=
  propLogic60 _ _ _ Shared03.fact149 Shared03.fact510 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact288 : TopologyByExample.DSpace (sp9) :=
  propLogic69 _ _ _ Shared01.fact506 fact287 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact289 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic49 _ _ _ Shared01.fact518 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact290 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic49 _ _ _ Shared01.fact513 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact291 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic49 _ _ _ Shared01.fact496 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact292 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic49 _ _ _ Shared01.fact511 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact293 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic49 _ _ _ Shared01.fact497 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact294 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic49 _ _ _ Shared01.fact499 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact295 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic60 _ _ _ Shared03.fact147 Shared03.fact505 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact296 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic69 _ _ _ Shared01.fact504 fact295 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition297 : Nonempty TopologyByExample.KhalimskyLine := by
  have h638 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h638
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition298 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h640 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h640
private theorem fact299 : ¬(CompactSpace (sp49)) :=
  have _h639 : Nonempty TopologyByExample.KhalimskyLine := condition297
  have _h641 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition298
  propLogic58 _ _ _ Shared03.fact143 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact300 : ¬(CompactSpace (sp9)) :=
  propLogic41 _ _ _ fact299 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact301 : LocallyCompactSpace (sp49) :=
  propLogic60 _ _ _ Shared03.fact146 Shared03.fact504 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact302 : LocallyCompactSpace (sp9) :=
  propLogic69 _ _ _ Shared01.fact510 fact301 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact303 : PrespectralSpace (sp49) :=
  propLogic60 _ _ _ Shared03.fact144 Shared03.fact500 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact304 : PrespectralSpace (sp9) :=
  propLogic69 _ _ _ Shared01.fact503 fact303 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact305 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h654 : Nonempty TopologyByExample.KhalimskyLine := condition297
  have _h655 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition298
  propLogic57 _ _ _ _ _ Shared03.fact493 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact306 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic41 _ _ _ fact305 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact307 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h660 : Nonempty TopologyByExample.KhalimskyLine := condition297
  have _h661 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition298
  propLogic61 _ _ _ Shared03.fact522 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact308 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic41 _ _ _ fact307 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact309 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic49 _ _ _ Shared01.fact519 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact310 : ¬(Finite (sp9)) :=
  propLogic49 _ _ _ Shared01.fact507 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact311 : ¬(Countable (sp49)) :=
  have _h670 : Nonempty TopologyByExample.KhalimskyLine := condition297
  have _h671 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition298
  propLogic61 _ _ _ Shared03.fact507 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact312 : ¬(Countable (sp9)) :=
  propLogic41 _ _ _ fact311 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact313 : FirstCountableTopology (sp49) :=
  propLogic60 _ _ _ Shared03.fact151 Shared03.fact517 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact314 : FirstCountableTopology (sp9) :=
  propLogic69 _ _ _ Shared01.fact508 fact313 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact315 : SecondCountableTopology (sp49) :=
  propLogic60 _ _ _ Shared03.fact161 Shared03.fact516 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact316 : SecondCountableTopology (sp9) :=
  propLogic69 _ _ _ Shared01.fact512 fact315 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact317 : ¬(BaireSpace (sp9)) :=
  propLogic49 _ _ _ Shared01.fact498 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact318 : T0Space (sp49) :=
  propLogic60 _ _ _ Shared03.fact164 Shared03.fact534 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact319 : T0Space (sp9) :=
  propLogic69 _ _ _ Shared01.fact515 fact318 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact320 : TopologyByExample.TDSpace (sp35) :=
  propLogic86 _ _ _ Shared03.fact165 Shared03.fact532 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact321 : ¬(T1Space (sp35)) :=
  propLogic84 _ _ _ Shared03.fact167 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact322 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic84 _ _ _ Shared03.fact155 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact323 : ¬(T2Space (sp35)) :=
  propLogic84 _ _ _ Shared03.fact168 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact324 : TopologyByExample.DSpace (sp35) :=
  propLogic86 _ _ _ Shared03.fact149 Shared03.fact511 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact325 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic85 _ _ _ Shared03.fact539 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact326 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic85 _ _ _ Shared03.fact529 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact327 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic85 _ _ _ Shared03.fact482 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact328 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic85 _ _ _ Shared03.fact525 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact329 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic85 _ _ _ Shared03.fact485 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact330 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic85 _ _ _ Shared03.fact492 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact331 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic86 _ _ _ Shared03.fact147 Shared03.fact506 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact332 : ¬(CompactSpace (sp35)) :=
  propLogic84 _ _ _ Shared03.fact143 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact333 : LocallyCompactSpace (sp35) :=
  propLogic86 _ _ _ Shared03.fact146 Shared03.fact521 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact334 : PrespectralSpace (sp35) :=
  propLogic86 _ _ _ Shared03.fact144 Shared03.fact501 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact335 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic85 _ _ _ Shared03.fact494 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact336 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic84 _ _ _ Shared03.fact156 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact337 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic84 _ _ _ Shared03.fact154 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact338 : ¬(Finite (sp35)) :=
  propLogic84 _ _ _ Shared03.fact150 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact339 : ¬(Countable (sp35)) :=
  propLogic85 _ _ _ Shared03.fact508 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact340 : FirstCountableTopology (sp35) :=
  propLogic86 _ _ _ Shared03.fact151 Shared03.fact518 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact341 : SecondCountableTopology (sp35) :=
  propLogic86 _ _ _ Shared03.fact161 Shared03.fact526 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact342 : ¬(BaireSpace (sp35)) :=
  propLogic85 _ _ _ Shared03.fact491 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact343 : T0Space (sp35) :=
  propLogic86 _ _ _ Shared03.fact164 Shared03.fact535 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact344 : TopologyByExample.TDSpace (sp58) :=
  propLogic69 _ _ _ Shared00.fact261 Shared02.fact149 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact345 : ¬(T1Space (sp58)) :=
  propLogic41 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact346 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic41 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact347 : ¬(T2Space (sp58)) :=
  propLogic41 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact348 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact909 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact349 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact920 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact350 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact921 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact351 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic49 _ _ _ Shared00.fact234 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact352 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic49 _ _ _ Shared00.fact262 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact353 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic49 _ _ _ Shared00.fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact354 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic49 _ _ _ Shared00.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact355 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic49 _ _ _ Shared00.fact251 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact356 : ¬(CompactSpace (sp58)) :=
  propLogic49 _ _ _ Shared00.fact246 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact357 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic49 _ _ _ Shared00.fact238 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact358 : ¬(PrespectralSpace (sp58)) :=
  propLogic49 _ _ _ Shared00.fact247 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact359 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic69 _ _ _ Shared00.fact243 Shared03.fact898 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact360 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic49 _ _ _ Shared00.fact260 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact361 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic49 _ _ _ Shared00.fact265 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact362 : ¬(Finite (sp58)) :=
  propLogic49 _ _ _ Shared00.fact257 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact363 : ¬(Countable (sp58)) :=
  propLogic49 _ _ _ Shared00.fact254 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact364 : FirstCountableTopology (sp58) :=
  propLogic69 _ _ _ Shared00.fact259 Shared03.fact911 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact365 : SecondCountableTopology (sp58) :=
  propLogic69 _ _ _ Shared00.fact258 Shared03.fact917 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact366 : ¬(BaireSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact894 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact367 : T0Space (sp58) :=
  propLogic69 _ _ _ Shared00.fact263 Shared03.fact919 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact368 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic85 _ _ _ Shared01.fact514 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact369 : ¬(T1Space (sp40)) :=
  propLogic85 _ _ _ Shared01.fact516 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact370 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic85 _ _ _ Shared01.fact509 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact371 : ¬(T2Space (sp40)) :=
  propLogic85 _ _ _ Shared01.fact517 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact372 : TopologyByExample.DSpace (sp40) :=
  propLogic86 _ _ _ Shared00.fact255 Shared01.fact506 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact373 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic85 _ _ _ Shared01.fact518 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact374 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic85 _ _ _ Shared01.fact513 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact375 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic84 _ _ _ Shared00.fact234 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact376 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic84 _ _ _ Shared00.fact262 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact377 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic84 _ _ _ Shared00.fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact378 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic84 _ _ _ Shared00.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact379 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic84 _ _ _ Shared00.fact251 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact380 : ¬(CompactSpace (sp40)) :=
  propLogic84 _ _ _ Shared00.fact246 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact381 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic84 _ _ _ Shared00.fact238 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact382 : ¬(PrespectralSpace (sp40)) :=
  propLogic84 _ _ _ Shared00.fact247 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact383 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic86 _ _ _ Shared00.fact243 Shared01.fact501 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact384 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic84 _ _ _ Shared00.fact260 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact385 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic84 _ _ _ Shared00.fact265 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact386 : ¬(Finite (sp40)) :=
  propLogic84 _ _ _ Shared00.fact257 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact387 : ¬(Countable (sp40)) :=
  propLogic84 _ _ _ Shared00.fact254 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact388 : FirstCountableTopology (sp40) :=
  propLogic86 _ _ _ Shared00.fact259 Shared01.fact508 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact389 : SecondCountableTopology (sp40) :=
  propLogic86 _ _ _ Shared00.fact258 Shared01.fact512 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact390 : ¬(BaireSpace (sp40)) :=
  propLogic85 _ _ _ Shared01.fact498 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact391 : T0Space (sp40) :=
  propLogic86 _ _ _ Shared00.fact263 Shared01.fact515 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact392 : TopologyByExample.TDSpace (sp46) :=
  propLogic69 _ _ _ Shared00.fact261 Shared01.fact247 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact393 : ¬(T1Space (sp46)) :=
  propLogic41 _ _ _ Shared01.fact249 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact394 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic41 _ _ _ Shared01.fact242 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact395 : ¬(T2Space (sp46)) :=
  propLogic41 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact396 : TopologyByExample.DSpace (sp46) :=
  propLogic69 _ _ _ Shared00.fact255 Shared01.fact239 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact397 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic41 _ _ _ Shared01.fact251 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact398 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic41 _ _ _ Shared01.fact246 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact399 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic49 _ _ _ Shared00.fact234 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact400 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic49 _ _ _ Shared00.fact262 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact401 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic49 _ _ _ Shared00.fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact402 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic49 _ _ _ Shared00.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact403 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic49 _ _ _ Shared00.fact251 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact404 : ¬(CompactSpace (sp46)) :=
  propLogic49 _ _ _ Shared00.fact246 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact405 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic49 _ _ _ Shared00.fact238 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact406 : ¬(PrespectralSpace (sp46)) :=
  propLogic49 _ _ _ Shared00.fact247 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact407 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic69 _ _ _ Shared00.fact243 Shared01.fact235 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact408 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic49 _ _ _ Shared00.fact260 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact409 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic49 _ _ _ Shared00.fact265 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact410 : ¬(Finite (sp46)) :=
  propLogic49 _ _ _ Shared00.fact257 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact411 : ¬(Countable (sp46)) :=
  propLogic49 _ _ _ Shared00.fact254 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact412 : FirstCountableTopology (sp46) :=
  propLogic69 _ _ _ Shared00.fact259 Shared01.fact241 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact413 : SecondCountableTopology (sp46) :=
  propLogic69 _ _ _ Shared00.fact258 Shared01.fact245 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact414 : ¬(BaireSpace (sp46)) :=
  propLogic41 _ _ _ Shared01.fact233 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact415 : T0Space (sp46) :=
  propLogic69 _ _ _ Shared00.fact263 Shared01.fact248 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact416 : TopologyByExample.TDSpace (sp64) :=
  propLogic70 _ _ _ Shared00.fact261 Shared03.fact530 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact417 : T1Space (sp64) :=
  propLogic70 _ _ _ Shared00.fact252 Shared03.fact487 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact418 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic61 _ _ _ Shared02.fact425 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact419 : ¬(T2Space (sp64)) :=
  propLogic61 _ _ _ Shared02.fact438 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact420 : TopologyByExample.DSpace (sp64) :=
  propLogic70 _ _ _ Shared00.fact255 Shared03.fact509 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact421 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic61 _ _ _ Shared03.fact527 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact422 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic61 _ _ _ Shared03.fact528 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact423 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic61 _ _ _ Shared02.fact391 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact424 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic61 _ _ _ Shared02.fact430 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact425 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic61 _ _ _ Shared02.fact399 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact426 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic61 _ _ _ Shared02.fact398 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact427 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic58 _ _ _ Shared00.fact251 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact428 : ¬(CompactSpace (sp64)) :=
  propLogic58 _ _ _ Shared00.fact246 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact429 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic58 _ _ _ Shared00.fact238 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact430 : ¬(PrespectralSpace (sp64)) :=
  propLogic58 _ _ _ Shared00.fact247 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact431 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic70 _ _ _ Shared00.fact243 Shared01.fact116 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact432 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic58 _ _ _ Shared00.fact260 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact433 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic61 _ _ _ Shared02.fact442 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact434 : ¬(Finite (sp64)) :=
  propLogic61 _ _ _ Shared02.fact420 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact435 : ¬(Countable (sp64)) :=
  propLogic58 _ _ _ Shared00.fact254 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact436 : FirstCountableTopology (sp64) :=
  propLogic70 _ _ _ Shared00.fact259 Shared03.fact515 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact437 : SecondCountableTopology (sp64) :=
  propLogic70 _ _ _ Shared00.fact258 Shared03.fact514 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact438 : ¬(BaireSpace (sp64)) :=
  propLogic61 _ _ _ Shared03.fact490 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact439 : T0Space (sp64) :=
  propLogic70 _ _ _ Shared00.fact263 Shared03.fact533 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact440 : TopologyByExample.TDSpace (sp37) :=
  propLogic47 _ _ fact344 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition441 : Nonempty (sp58) := by
  have h932 : Nonempty TopologyByExample.NatUpperSpace := condition33
  let : Nonempty TopologyByExample.NatUpperSpace := h932
  have h931 : Nonempty (sp58) := inferInstance
  exact h931
private theorem fact442 : ¬(T1Space (sp37)) :=
  have _h933 : Nonempty (sp58) := condition441
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact443 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h936 : Nonempty (sp58) := condition441
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact444 : ¬(T2Space (sp37)) :=
  have _h939 : Nonempty (sp58) := condition441
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact445 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic42 _ _ fact348 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact446 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic42 _ _ fact349 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact447 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic42 _ _ fact350 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact448 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic42 _ _ fact351 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact449 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic42 _ _ fact352 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact450 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic42 _ _ fact353 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact451 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic42 _ _ fact354 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact452 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic42 _ _ fact355 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact453 : CompactSpace (sp37) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact454 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic42 _ _ fact357 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact455 : ¬(PrespectralSpace (sp37)) :=
  propLogic42 _ _ fact358 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact456 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic47 _ _ fact359 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact457 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic42 _ _ fact360 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact458 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h968 : Nonempty (sp58) := condition441
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact459 : ¬(Finite (sp37)) :=
  propLogic42 _ _ fact362 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact460 : ¬(Countable (sp37)) :=
  propLogic42 _ _ fact363 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact461 : FirstCountableTopology (sp37) :=
  propLogic47 _ _ fact364 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact462 : SecondCountableTopology (sp37) :=
  propLogic47 _ _ fact365 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact463 : ¬(BaireSpace (sp37)) :=
  propLogic42 _ _ fact366 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact464 : T0Space (sp37) :=
  propLogic47 _ _ fact367 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact465 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic42 _ _ fact368 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition466 : Nonempty (CofiniteTopology ℕ) := by
  have h988 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h988
  have h987 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h988
    exact (inferInstance))
  exact h987
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition467 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h990 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h990
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition468 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h989 : Nonempty (CofiniteTopology ℕ) := condition466
  let : Nonempty (CofiniteTopology ℕ) := h989
  have h991 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  let : Nonempty TopologyByExample.NatTopScottSpace := h991
  have h986 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h986
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition469 : Nonempty (sp40) := by
  have h992 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition468
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h992
  have h985 : Nonempty (sp40) := inferInstance
  exact h985
private theorem fact470 : ¬(T1Space (sp21)) :=
  have _h993 : Nonempty (sp40) := condition469
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact471 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h996 : Nonempty (sp40) := condition469
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact472 : ¬(T2Space (sp21)) :=
  have _h999 : Nonempty (sp40) := condition469
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact473 : TopologyByExample.DSpace (sp21) :=
  propLogic47 _ _ fact372 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact474 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic42 _ _ fact373 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact475 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic42 _ _ fact374 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact476 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic42 _ _ fact375 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact477 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic42 _ _ fact376 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact478 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic42 _ _ fact377 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact479 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic42 _ _ fact378 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact480 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic42 _ _ fact379 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact481 : CompactSpace (sp21) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact482 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic42 _ _ fact381 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact483 : ¬(PrespectralSpace (sp21)) :=
  propLogic42 _ _ fact382 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact484 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic47 _ _ fact383 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact485 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic42 _ _ fact384 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact486 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1028 : Nonempty (sp40) := condition469
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact487 : ¬(Finite (sp21)) :=
  propLogic42 _ _ fact386 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact488 : ¬(Countable (sp21)) :=
  propLogic42 _ _ fact387 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact489 : FirstCountableTopology (sp21) :=
  propLogic47 _ _ fact388 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact490 : SecondCountableTopology (sp21) :=
  propLogic47 _ _ fact389 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact491 : ¬(BaireSpace (sp21)) :=
  propLogic42 _ _ fact390 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact492 : T0Space (sp21) :=
  propLogic47 _ _ fact391 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact493 : TopologyByExample.TDSpace (sp47) :=
  propLogic47 _ _ fact416 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition494 : Nonempty (sp64) := by
  have h1046 : Nonempty (CofiniteTopology ℕ) := condition466
  let : Nonempty (CofiniteTopology ℕ) := h1046
  have h1045 : Nonempty (sp64) := inferInstance
  exact h1045
private theorem fact495 : ¬(T1Space (sp47)) :=
  have _h1047 : Nonempty (sp64) := condition494
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact496 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1050 : Nonempty (sp64) := condition494
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact497 : ¬(T2Space (sp47)) :=
  have _h1053 : Nonempty (sp64) := condition494
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact498 : TopologyByExample.DSpace (sp47) :=
  propLogic47 _ _ fact420 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact499 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic42 _ _ fact421 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact500 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic42 _ _ fact422 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact501 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic42 _ _ fact423 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact502 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic42 _ _ fact424 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact503 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic42 _ _ fact425 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact504 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic42 _ _ fact426 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact505 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic42 _ _ fact427 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact506 : CompactSpace (sp47) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact507 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic42 _ _ fact429 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact508 : ¬(PrespectralSpace (sp47)) :=
  propLogic42 _ _ fact430 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact509 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic47 _ _ fact431 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact510 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic42 _ _ fact432 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact511 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1082 : Nonempty (sp64) := condition494
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact512 : ¬(Finite (sp47)) :=
  propLogic42 _ _ fact434 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact513 : ¬(Countable (sp47)) :=
  propLogic42 _ _ fact435 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact514 : FirstCountableTopology (sp47) :=
  propLogic47 _ _ fact436 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact515 : SecondCountableTopology (sp47) :=
  propLogic47 _ _ fact437 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact516 : ¬(BaireSpace (sp47)) :=
  propLogic42 _ _ fact438 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact517 : T0Space (sp47) :=
  propLogic47 _ _ fact439 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact518 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact519 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1099 : Nonempty TopologyByExample.KirchSpace := condition193
  propLogic3 _ _ fact191 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact520 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic31 _ _ _ fact518 fact519 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact521 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic20 _ _ _ fact157 fact520 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact522 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact158 fact521 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact523 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic21 _ _ _ fact156 fact182 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact524 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact523 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact525 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact524 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact526 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact525 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact527 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic10 _ _ _ fact168 fact524 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact528 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact529 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic118 _ _ _ _ fact528 fact156 fact182 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact530 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact529 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact531 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact524 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact532 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact530 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact533 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic119 _ _ _ fact191 fact519 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact534 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic20 _ _ _ fact196 fact533 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact535 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic25 _ _ _ fact187 fact528 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact536 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic84 _ _ _ Shared03.fact352 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact537 : ¬(T1Space (sp14)) :=
  propLogic84 _ _ _ Shared03.fact680 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact538 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic84 _ _ _ Shared03.fact667 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact539 : ¬(T2Space (sp14)) :=
  propLogic84 _ _ _ Shared03.fact682 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact540 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic85 _ _ _ Shared01.fact532 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact541 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic85 _ _ _ fact540 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact542 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic85 _ _ _ Shared01.fact541 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact543 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic85 _ _ _ fact542 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact544 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic85 _ _ _ Shared01.fact538 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact545 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic85 _ _ _ fact544 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact546 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic84 _ _ _ Shared03.fact353 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact547 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic85 _ _ _ Shared01.fact535 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact548 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic85 _ _ _ fact547 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact549 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic85 _ _ _ Shared01.fact521 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact550 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic85 _ _ _ fact549 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact551 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic85 _ _ _ Shared01.fact523 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact552 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic85 _ _ _ fact551 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact553 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic86 _ _ _ Shared03.fact147 Shared01.fact528 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact554 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic86 _ _ _ Shared03.fact382 fact553 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact555 : ¬(CompactSpace (sp39)) :=
  propLogic84 _ _ _ Shared03.fact143 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact556 : ¬(CompactSpace (sp14)) :=
  propLogic85 _ _ _ fact555 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact557 : LocallyCompactSpace (sp39) :=
  propLogic86 _ _ _ Shared03.fact146 Shared01.fact534 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact558 : LocallyCompactSpace (sp14) :=
  propLogic86 _ _ _ Shared03.fact363 fact557 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact559 : PrespectralSpace (sp39) :=
  propLogic86 _ _ _ Shared03.fact144 Shared01.fact527 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact560 : PrespectralSpace (sp14) :=
  propLogic86 _ _ _ Shared03.fact378 fact559 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact561 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic86 _ _ _ Shared03.fact140 Shared01.fact525 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact562 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic86 _ _ _ Shared03.fact821 fact561 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact563 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic84 _ _ _ Shared03.fact156 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact564 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic85 _ _ _ fact563 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact565 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic84 _ _ _ Shared03.fact686 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact566 : ¬(Finite (sp14)) :=
  propLogic84 _ _ _ Shared03.fact663 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact567 : Countable (sp39) :=
  propLogic86 _ _ _ Shared03.fact148 Shared01.fact530 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact568 : Countable (sp14) :=
  propLogic86 _ _ _ Shared03.fact393 fact567 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact569 : FirstCountableTopology (sp39) :=
  propLogic86 _ _ _ Shared03.fact151 Shared01.fact533 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact570 : FirstCountableTopology (sp14) :=
  propLogic86 _ _ _ Shared03.fact395 fact569 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact571 : SecondCountableTopology (sp39) :=
  propLogic86 _ _ _ Shared03.fact161 Shared01.fact537 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact572 : SecondCountableTopology (sp14) :=
  propLogic86 _ _ _ Shared03.fact394 fact571 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact573 : ¬(BaireSpace (sp39)) :=
  propLogic85 _ _ _ Shared01.fact522 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact574 : ¬(BaireSpace (sp14)) :=
  propLogic85 _ _ _ fact573 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact575 : T0Space (sp39) :=
  propLogic86 _ _ _ Shared03.fact164 Shared01.fact540 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact576 : T0Space (sp14) :=
  propLogic86 _ _ _ Shared03.fact351 fact575 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact577 : TopologyByExample.TDSpace (sp39) :=
  propLogic86 _ _ _ Shared03.fact165 Shared01.fact539 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact578 : ¬(T1Space (sp39)) :=
  propLogic84 _ _ _ Shared03.fact167 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact579 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic84 _ _ _ Shared03.fact155 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact580 : ¬(T2Space (sp39)) :=
  propLogic84 _ _ _ Shared03.fact168 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact581 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic85 _ _ _ Shared01.fact520 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact582 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic84 _ _ _ Shared03.fact154 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact583 : ¬(Finite (sp39)) :=
  propLogic84 _ _ _ Shared03.fact150 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact584 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic85 _ _ _ Shared01.fact514 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact585 : ¬(T1Space (sp38)) :=
  propLogic84 _ _ _ Shared03.fact167 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact586 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic84 _ _ _ Shared03.fact155 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact587 : ¬(T2Space (sp38)) :=
  propLogic84 _ _ _ Shared03.fact168 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact588 : TopologyByExample.DSpace (sp38) :=
  propLogic86 _ _ _ Shared03.fact149 Shared01.fact506 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact589 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic85 _ _ _ Shared01.fact518 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact590 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic85 _ _ _ Shared01.fact513 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact591 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic85 _ _ _ Shared01.fact496 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact592 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic85 _ _ _ Shared01.fact511 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact593 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic85 _ _ _ Shared01.fact497 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact594 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic85 _ _ _ Shared01.fact499 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact595 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic86 _ _ _ Shared03.fact147 Shared01.fact504 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact596 : ¬(CompactSpace (sp38)) :=
  propLogic84 _ _ _ Shared03.fact143 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact597 : LocallyCompactSpace (sp38) :=
  propLogic86 _ _ _ Shared03.fact146 Shared01.fact510 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact598 : PrespectralSpace (sp38) :=
  propLogic86 _ _ _ Shared03.fact144 Shared01.fact503 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact599 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic86 _ _ _ Shared03.fact140 Shared01.fact501 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact600 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic84 _ _ _ Shared03.fact156 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact601 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic84 _ _ _ Shared03.fact154 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact602 : ¬(Finite (sp38)) :=
  propLogic84 _ _ _ Shared03.fact150 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact603 : Countable (sp38) :=
  propLogic86 _ _ _ Shared03.fact148 Shared01.fact505 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact604 : FirstCountableTopology (sp38) :=
  propLogic86 _ _ _ Shared03.fact151 Shared01.fact508 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact605 : SecondCountableTopology (sp38) :=
  propLogic86 _ _ _ Shared03.fact161 Shared01.fact512 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact606 : ¬(BaireSpace (sp38)) :=
  propLogic85 _ _ _ Shared01.fact498 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact607 : T0Space (sp38) :=
  propLogic86 _ _ _ Shared03.fact164 Shared01.fact515 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact608 : TopologyByExample.TDSpace (sp63) :=
  propLogic70 _ _ _ Shared03.fact165 Shared03.fact530 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact609 : ¬(T1Space (sp63)) :=
  propLogic58 _ _ _ Shared03.fact167 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact610 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic61 _ _ _ Shared02.fact425 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact611 : ¬(T2Space (sp63)) :=
  propLogic61 _ _ _ Shared02.fact438 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact612 : TopologyByExample.DSpace (sp63) :=
  propLogic70 _ _ _ Shared03.fact149 Shared03.fact509 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact613 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic61 _ _ _ Shared03.fact527 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact614 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic61 _ _ _ Shared03.fact528 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact615 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic61 _ _ _ Shared02.fact391 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact616 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic61 _ _ _ Shared02.fact430 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact617 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic61 _ _ _ Shared02.fact399 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact618 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic61 _ _ _ Shared02.fact398 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact619 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic70 _ _ _ Shared03.fact147 Shared03.fact503 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact620 : ¬(CompactSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact143 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact621 : LocallyCompactSpace (sp63) :=
  propLogic70 _ _ _ Shared03.fact146 Shared03.fact502 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact622 : PrespectralSpace (sp63) :=
  propLogic70 _ _ _ Shared03.fact144 Shared03.fact499 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact623 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic70 _ _ _ Shared03.fact140 Shared01.fact116 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact624 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact156 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact625 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic61 _ _ _ Shared02.fact442 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact626 : ¬(Finite (sp63)) :=
  propLogic61 _ _ _ Shared02.fact420 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact627 : Countable (sp63) :=
  propLogic70 _ _ _ Shared03.fact148 Shared03.fact486 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact628 : FirstCountableTopology (sp63) :=
  propLogic70 _ _ _ Shared03.fact151 Shared03.fact515 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact629 : SecondCountableTopology (sp63) :=
  propLogic70 _ _ _ Shared03.fact161 Shared03.fact514 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact630 : ¬(BaireSpace (sp63)) :=
  propLogic61 _ _ _ Shared03.fact490 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact631 : T0Space (sp63) :=
  propLogic70 _ _ _ Shared03.fact164 Shared03.fact533 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact632 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic84 _ _ _ Shared03.fact352 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact633 : ¬(T1Space (sp29)) :=
  propLogic84 _ _ _ Shared03.fact680 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact634 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic84 _ _ _ Shared03.fact667 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact635 : ¬(T2Space (sp29)) :=
  propLogic84 _ _ _ Shared03.fact682 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact636 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic85 _ _ _ Shared02.fact868 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact637 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic85 _ _ _ Shared02.fact903 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact638 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic85 _ _ _ Shared02.fact889 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact639 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic84 _ _ _ Shared03.fact353 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact640 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic86 _ _ _ Shared02.fact953 Shared02.fact885 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact641 : TopologyByExample.BSpace (sp56) :=
  propLogic69 _ _ _ Shared03.fact135 Shared02.fact130 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact642 : TopologyByExample.BSpace (sp29) :=
  propLogic86 _ _ _ Shared03.fact359 fact641 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact643 : TopologyByExample.CSpace (sp56) :=
  propLogic69 _ _ _ Shared03.fact139 Shared02.fact132 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact644 : TopologyByExample.CSpace (sp29) :=
  propLogic86 _ _ _ Shared03.fact362 fact643 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact645 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic86 _ _ _ Shared03.fact382 Shared02.fact867 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact646 : ¬(CompactSpace (sp29)) :=
  propLogic85 _ _ _ Shared02.fact860 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact647 : LocallyCompactSpace (sp29) :=
  propLogic86 _ _ _ Shared03.fact363 Shared02.fact879 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact648 : PrespectralSpace (sp29) :=
  propLogic86 _ _ _ Shared03.fact378 Shared02.fact864 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact649 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic69 _ _ _ Shared03.fact140 Shared03.fact898 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact650 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic86 _ _ _ Shared03.fact821 fact649 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact651 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic85 _ _ _ Shared02.fact881 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact652 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic84 _ _ _ Shared03.fact686 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact653 : ¬(Finite (sp29)) :=
  propLogic84 _ _ _ Shared03.fact663 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact654 : Countable (sp56) :=
  propLogic69 _ _ _ Shared03.fact148 Shared03.fact916 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact655 : Countable (sp29) :=
  propLogic86 _ _ _ Shared03.fact393 fact654 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact656 : FirstCountableTopology (sp29) :=
  propLogic86 _ _ _ Shared03.fact395 Shared02.fact872 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact657 : SecondCountableTopology (sp29) :=
  propLogic86 _ _ _ Shared03.fact394 Shared02.fact888 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact658 : ¬(BaireSpace (sp29)) :=
  propLogic85 _ _ _ Shared02.fact856 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact659 : T0Space (sp29) :=
  propLogic86 _ _ _ Shared03.fact351 Shared02.fact892 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact660 : TopologyByExample.TDSpace (sp56) :=
  propLogic69 _ _ _ Shared03.fact165 Shared02.fact149 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact661 : AlexandrovDiscrete (sp56) :=
  propLogic69 _ _ _ Shared03.fact134 Shared03.fact905 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact662 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic42 _ _ fact584 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition663 : Nonempty (sp38) := by
  have h1385 : Nonempty TopologyByExample.KhalimskyLine := condition297
  let : Nonempty TopologyByExample.KhalimskyLine := h1385
  have h1384 : Nonempty (sp38) := inferInstance
  exact h1384
private theorem fact664 : ¬(T1Space (sp17)) :=
  have _h1386 : Nonempty (sp38) := condition663
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact665 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h1389 : Nonempty (sp38) := condition663
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact666 : ¬(T2Space (sp17)) :=
  have _h1392 : Nonempty (sp38) := condition663
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact667 : TopologyByExample.DSpace (sp17) :=
  propLogic47 _ _ fact588 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact668 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic42 _ _ fact589 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact669 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic42 _ _ fact590 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact670 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic42 _ _ fact591 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact671 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic42 _ _ fact592 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact672 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic42 _ _ fact593 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact673 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic42 _ _ fact594 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact674 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic47 _ _ fact595 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact675 : CompactSpace (sp17) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact676 : LocallyCompactSpace (sp17) :=
  propLogic47 _ _ fact597 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact677 : PrespectralSpace (sp17) :=
  propLogic47 _ _ fact598 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact678 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic47 _ _ fact599 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact679 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic42 _ _ fact600 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact680 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h1421 : Nonempty (sp38) := condition663
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact681 : ¬(Finite (sp17)) :=
  propLogic42 _ _ fact602 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact682 : Countable (sp17) :=
  propLogic47 _ _ fact603 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact683 : FirstCountableTopology (sp17) :=
  propLogic47 _ _ fact604 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact684 : SecondCountableTopology (sp17) :=
  propLogic47 _ _ fact605 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact685 : ¬(BaireSpace (sp17)) :=
  propLogic42 _ _ fact606 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact686 : T0Space (sp17) :=
  propLogic47 _ _ fact607 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact687 : TopologyByExample.TDSpace (sp43) :=
  propLogic47 _ _ fact608 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition688 : Nonempty (sp63) := by
  have h1439 : Nonempty TopologyByExample.KhalimskyLine := condition297
  let : Nonempty TopologyByExample.KhalimskyLine := h1439
  have h1438 : Nonempty (sp63) := inferInstance
  exact h1438
private theorem fact689 : ¬(T1Space (sp43)) :=
  have _h1440 : Nonempty (sp63) := condition688
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact690 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h1443 : Nonempty (sp63) := condition688
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact691 : ¬(T2Space (sp43)) :=
  have _h1446 : Nonempty (sp63) := condition688
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact692 : TopologyByExample.DSpace (sp43) :=
  propLogic47 _ _ fact612 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact693 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic42 _ _ fact613 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact694 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic42 _ _ fact614 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact695 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic42 _ _ fact615 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact696 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic42 _ _ fact616 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact697 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic42 _ _ fact617 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact698 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic42 _ _ fact618 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact699 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic47 _ _ fact619 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact700 : CompactSpace (sp43) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact701 : LocallyCompactSpace (sp43) :=
  propLogic47 _ _ fact621 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact702 : PrespectralSpace (sp43) :=
  propLogic47 _ _ fact622 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact703 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic47 _ _ fact623 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact704 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic42 _ _ fact624 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact705 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h1475 : Nonempty (sp63) := condition688
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact706 : ¬(Finite (sp43)) :=
  propLogic42 _ _ fact626 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact707 : Countable (sp43) :=
  propLogic47 _ _ fact627 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact708 : FirstCountableTopology (sp43) :=
  propLogic47 _ _ fact628 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact709 : SecondCountableTopology (sp43) :=
  propLogic47 _ _ fact629 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact710 : ¬(BaireSpace (sp43)) :=
  propLogic42 _ _ fact630 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact711 : T0Space (sp43) :=
  propLogic47 _ _ fact631 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact712 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic42 _ _ fact632 («conditional_rule.open-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition713 : Nonempty (sp29) := by
  have h1493 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  let : Nonempty TopologyByExample.NatTopScottSpace := h1493
  have h1492 : Nonempty (sp29) := inferInstance
  exact h1492
private theorem fact714 : ¬(T1Space (sp8)) :=
  have _h1494 : Nonempty (sp29) := condition713
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact715 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h1497 : Nonempty (sp29) := condition713
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact716 : ¬(T2Space (sp8)) :=
  have _h1500 : Nonempty (sp29) := condition713
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact717 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic42 _ _ fact636 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact718 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic42 _ _ fact637 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact719 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic42 _ _ fact638 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact720 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic42 _ _ fact639 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact721 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic47 _ _ fact640 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact722 : TopologyByExample.BSpace (sp8) :=
  propLogic47 _ _ fact642 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact723 : TopologyByExample.CSpace (sp8) :=
  propLogic47 _ _ fact644 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact724 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic47 _ _ fact645 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact725 : CompactSpace (sp8) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact726 : LocallyCompactSpace (sp8) :=
  propLogic47 _ _ fact647 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact727 : PrespectralSpace (sp8) :=
  propLogic47 _ _ fact648 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact728 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic47 _ _ fact650 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact729 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic42 _ _ fact651 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact730 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1529 : Nonempty (sp29) := condition713
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact731 : ¬(Finite (sp8)) :=
  propLogic42 _ _ fact653 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact732 : Countable (sp8) :=
  propLogic47 _ _ fact655 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact733 : FirstCountableTopology (sp8) :=
  propLogic47 _ _ fact656 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact734 : SecondCountableTopology (sp8) :=
  propLogic47 _ _ fact657 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact735 : ¬(BaireSpace (sp8)) :=
  propLogic42 _ _ fact658 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact736 : T0Space (sp8) :=
  propLogic47 _ _ fact659 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact737 : TopologyByExample.TDSpace (sp33) :=
  propLogic47 _ _ fact660 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition738 : Nonempty (sp56) := by
  have h1547 : Nonempty TopologyByExample.KhalimskyLine := condition297
  let : Nonempty TopologyByExample.KhalimskyLine := h1547
  have h1546 : Nonempty (sp56) := inferInstance
  exact h1546
private theorem fact739 : ¬(T1Space (sp33)) :=
  have _h1548 : Nonempty (sp56) := condition738
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact740 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h1551 : Nonempty (sp56) := condition738
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact741 : ¬(T2Space (sp33)) :=
  have _h1554 : Nonempty (sp56) := condition738
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact742 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic42 _ _ Shared02.fact868 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact743 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic42 _ _ Shared02.fact903 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact744 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic42 _ _ Shared02.fact889 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact745 : AlexandrovDiscrete (sp33) :=
  propLogic47 _ _ fact661 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact746 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic47 _ _ Shared02.fact885 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact747 : TopologyByExample.BSpace (sp33) :=
  propLogic47 _ _ fact641 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact748 : TopologyByExample.CSpace (sp33) :=
  propLogic47 _ _ fact643 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact749 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic47 _ _ Shared02.fact867 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact750 : CompactSpace (sp33) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact751 : LocallyCompactSpace (sp33) :=
  propLogic47 _ _ Shared02.fact879 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact752 : PrespectralSpace (sp33) :=
  propLogic47 _ _ Shared02.fact864 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact753 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic47 _ _ fact649 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact754 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic42 _ _ Shared02.fact881 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact755 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h1583 : Nonempty (sp56) := condition738
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact756 : ¬(Finite (sp33)) :=
  propLogic42 _ _ Shared02.fact870 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact757 : Countable (sp33) :=
  propLogic47 _ _ fact654 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact758 : FirstCountableTopology (sp33) :=
  propLogic47 _ _ Shared02.fact872 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact759 : SecondCountableTopology (sp33) :=
  propLogic47 _ _ Shared02.fact888 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact760 : ¬(BaireSpace (sp33)) :=
  propLogic42 _ _ Shared02.fact856 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact761 : T0Space (sp33) :=
  propLogic47 _ _ Shared02.fact892 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact762 : TopologyByExample.TDSpace (sp5) :=
  propLogic47 _ _ fact31 («conditional_rule.closed-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition763 : Nonempty (sp65) := by
  have h1601 : Nonempty (sp65) := inferInstance
  exact h1601
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition764 : Nonempty (sp24) := by
  have h1602 : Nonempty (sp65) := condition763
  let : Nonempty (sp65) := h1602
  have h1600 : Nonempty (sp24) := inferInstance
  exact h1600
private theorem fact765 : ¬(T1Space (sp5)) :=
  have _h1603 : Nonempty (sp24) := condition764
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp24)))
private theorem fact766 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1606 : Nonempty (sp24) := condition764
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp24)))
private theorem fact767 : ¬(T2Space (sp5)) :=
  have _h1609 : Nonempty (sp24) := condition764
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp24)))
private theorem fact768 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic42 _ _ fact41 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact769 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic42 _ _ fact43 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact770 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic42 _ _ fact45 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact771 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic95 _ _ fact48 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact772 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic96 _ _ _ fact50 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact773 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic42 _ _ fact61 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact774 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic42 _ _ fact63 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact775 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic47 _ _ fact71 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact776 : ¬(CompactSpace (sp5)) :=
  propLogic42 _ _ fact73 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact777 : LocallyCompactSpace (sp5) :=
  propLogic47 _ _ fact75 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact778 : ¬(PrespectralSpace (sp5)) :=
  propLogic42 _ _ fact76 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact779 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic42 _ _ fact78 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact780 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic42 _ _ fact83 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact781 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1638 : Nonempty (sp24) := condition764
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact782 : ¬(Finite (sp5)) :=
  propLogic42 _ _ fact87 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact783 : ¬(Countable (sp5)) :=
  propLogic42 _ _ fact92 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact784 : ¬(FirstCountableTopology (sp5)) :=
  propLogic42 _ _ fact97 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact785 : ¬(SecondCountableTopology (sp5)) :=
  propLogic42 _ _ fact100 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact786 : BaireSpace (sp5) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact787 : T0Space (sp5) :=
  propLogic47 _ _ fact106 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact788 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic42 _ _ fact107 («conditional_rule.closed-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition789 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1656 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1656
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition790 : Nonempty (sp20) := by
  have h1657 : Nonempty TopologyByExample.SpecRealSpace := condition789
  let : Nonempty TopologyByExample.SpecRealSpace := h1657
  have h1655 : Nonempty (sp20) := inferInstance
  exact h1655
private theorem fact791 : ¬(T1Space (sp3)) :=
  have _h1658 : Nonempty (sp20) := condition790
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp20)))
private theorem fact792 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h1661 : Nonempty (sp20) := condition790
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp20)))
private theorem fact793 : ¬(T2Space (sp3)) :=
  have _h1664 : Nonempty (sp20) := condition790
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp20)))
private theorem fact794 : TopologyByExample.DSpace (sp3) :=
  propLogic47 _ _ fact115 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact795 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic42 _ _ fact117 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact796 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic42 _ _ fact119 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact797 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic95 _ _ fact121 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact798 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic96 _ _ _ fact123 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact799 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic42 _ _ fact125 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact800 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic42 _ _ fact127 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact801 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic47 _ _ fact129 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact802 : ¬(CompactSpace (sp3)) :=
  propLogic42 _ _ fact131 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact803 : LocallyCompactSpace (sp3) :=
  propLogic47 _ _ fact133 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact804 : ¬(PrespectralSpace (sp3)) :=
  propLogic42 _ _ fact135 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact805 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic42 _ _ fact137 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact806 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic42 _ _ fact139 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact807 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h1693 : Nonempty (sp20) := condition790
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact808 : ¬(Finite (sp3)) :=
  propLogic42 _ _ fact143 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact809 : ¬(Countable (sp3)) :=
  propLogic42 _ _ fact145 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact810 : ¬(FirstCountableTopology (sp3)) :=
  propLogic42 _ _ fact147 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact811 : ¬(SecondCountableTopology (sp3)) :=
  propLogic42 _ _ fact149 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact812 : BaireSpace (sp3) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact813 : T0Space (sp3) :=
  propLogic47 _ _ fact153 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact814 : ¬(TopologyByExample.TDSpace (sp51)) :=
  have _h1708 : Nonempty (sp66) := condition32
  have _h1709 : Nonempty TopologyByExample.SpecRealSpace := condition789
  propLogic41 _ _ _ Shared03.fact733 («conditional_rule.product-t-d» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact815 : ¬(T1Space (sp51)) :=
  have _h1712 : Nonempty (sp66) := condition32
  have _h1713 : Nonempty TopologyByExample.SpecRealSpace := condition789
  propLogic41 _ _ _ Shared03.fact737 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact816 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1716 : Nonempty (sp66) := condition32
  have _h1717 : Nonempty TopologyByExample.SpecRealSpace := condition789
  propLogic51 _ _ _ Shared03.fact191 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact817 : ¬(T2Space (sp51)) :=
  have _h1720 : Nonempty (sp66) := condition32
  have _h1721 : Nonempty TopologyByExample.SpecRealSpace := condition789
  propLogic49 _ _ _ Shared03.fact195 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact818 : TopologyByExample.DSpace (sp51) :=
  propLogic46 _ _ _ Shared03.fact188 Shared03.fact726 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact819 : TopologyByExample.SoberSpace (sp51) :=
  propLogic46 _ _ _ Shared03.fact193 Shared03.fact714 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact820 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic2 _ _ fact819 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact821 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h1730 : Nonempty (sp66) := condition32
  have _h1731 : Nonempty TopologyByExample.SpecRealSpace := condition789
  propLogic49 _ _ _ Shared03.fact172 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact822 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h1734 : Nonempty (sp66) := condition32
  have _h1735 : Nonempty TopologyByExample.SpecRealSpace := condition789
  propLogic50 _ _ _ _ _ Shared03.fact192 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact823 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h1738 : Nonempty (sp66) := condition32
  have _h1739 : Nonempty TopologyByExample.SpecRealSpace := condition789
  propLogic49 _ _ _ Shared03.fact171 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact824 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h1742 : Nonempty (sp66) := condition32
  have _h1743 : Nonempty TopologyByExample.SpecRealSpace := condition789
  propLogic49 _ _ _ Shared03.fact177 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact825 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic46 _ _ _ Shared03.fact185 Shared02.fact460 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact826 : ¬(CompactSpace (sp51)) :=
  have _h1748 : Nonempty (sp66) := condition32
  have _h1749 : Nonempty TopologyByExample.SpecRealSpace := condition789
  propLogic49 _ _ _ Shared03.fact181 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact827 : LocallyCompactSpace (sp51) :=
  propLogic46 _ _ _ Shared03.fact184 Shared03.fact713 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact828 : ¬(PrespectralSpace (sp51)) :=
  have _h1754 : Nonempty (sp66) := condition32
  have _h1755 : Nonempty TopologyByExample.SpecRealSpace := condition789
  propLogic49 _ _ _ Shared03.fact170 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact829 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h1758 : Nonempty (sp66) := condition32
  have _h1759 : Nonempty TopologyByExample.SpecRealSpace := condition789
  propLogic71 _ _ _ _ _ Shared03.fact178 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact830 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1762 : Nonempty (sp66) := condition32
  have _h1763 : Nonempty TopologyByExample.SpecRealSpace := condition789
  propLogic49 _ _ _ Shared03.fact189 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact831 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1766 : Nonempty (sp66) := condition32
  have _h1767 : Nonempty TopologyByExample.SpecRealSpace := condition789
  propLogic49 _ _ _ Shared03.fact196 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact832 : ¬(Finite (sp51)) :=
  have _h1770 : Nonempty (sp66) := condition32
  have _h1771 : Nonempty TopologyByExample.SpecRealSpace := condition789
  propLogic49 _ _ _ Shared03.fact190 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact833 : ¬(Countable (sp51)) :=
  have _h1774 : Nonempty (sp66) := condition32
  have _h1775 : Nonempty TopologyByExample.SpecRealSpace := condition789
  propLogic49 _ _ _ Shared03.fact187 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact834 : ¬(FirstCountableTopology (sp51)) :=
  have _h1778 : Nonempty (sp66) := condition32
  propLogic12 _ _ Shared01.fact678 («conditional_rule.product-first-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact835 : ¬(SecondCountableTopology (sp51)) :=
  have _h1781 : Nonempty (sp66) := condition32
  propLogic12 _ _ Shared01.fact823 («conditional_rule.product-second-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact836 : BaireSpace (sp51) :=
  have _h1784 : Nonempty (sp66) := condition32
  have _h1785 : Nonempty TopologyByExample.SpecRealSpace := condition789
  propLogic52 _ _ _ _ _ _ _ Shared03.fact174 Shared03.fact713 Shared03.fact715 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact837 : T0Space (sp51) :=
  propLogic46 _ _ _ Shared03.fact194 Shared03.fact725 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact838 : TopologyByExample.TDSpace (sp44) :=
  propLogic46 _ _ _ fact29 Shared02.fact171 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition839 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1793 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1793
private theorem fact840 : ¬(T1Space (sp44)) :=
  have _h1792 : Nonempty (sp65) := condition763
  have _h1794 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition839
  propLogic41 _ _ _ Shared02.fact172 («conditional_rule.product-t1» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact841 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1797 : Nonempty (sp65) := condition763
  have _h1798 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition839
  propLogic53 _ _ _ Shared02.fact166 («conditional_rule.product-kc-space-factors» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact842 : ¬(T2Space (sp44)) :=
  have _h1801 : Nonempty (sp65) := condition763
  have _h1802 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition839
  propLogic41 _ _ _ Shared02.fact173 («conditional_rule.product-t2» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact843 : TopologyByExample.DSpace (sp65) :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp65)))
private theorem fact844 : TopologyByExample.DSpace (sp44) :=
  propLogic46 _ _ _ fact843 Shared03.fact619 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact845 : TopologyByExample.SoberSpace (sp65) :=
  propLogic37 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact846 : TopologyByExample.SoberSpace (sp44) :=
  propLogic46 _ _ _ fact845 Shared03.fact633 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact847 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic2 _ _ fact846 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp44)))
private theorem fact848 : ¬(AlexandrovDiscrete (sp44)) :=
  have _h1815 : Nonempty (sp65) := condition763
  have _h1816 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition839
  propLogic49 _ _ _ fact47 («conditional_rule.product-alexandrov» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact849 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  have _h1819 : Nonempty (sp65) := condition763
  have _h1820 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition839
  propLogic50 _ _ _ _ _ fact49 («conditional_rule.product-scott-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact850 : ¬(TopologyByExample.BSpace (sp44)) :=
  have _h1823 : Nonempty (sp65) := condition763
  have _h1824 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition839
  propLogic49 _ _ _ fact60 («conditional_rule.product-b-space» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact851 : ¬(TopologyByExample.CSpace (sp44)) :=
  have _h1827 : Nonempty (sp65) := condition763
  have _h1828 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition839
  propLogic49 _ _ _ fact62 («conditional_rule.product-c-space» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact852 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic46 _ _ _ fact69 Shared02.fact161 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact853 : CompactSpace (sp44) :=
  propLogic46 _ _ _ fact66 Shared03.fact606 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact854 : LocallyCompactSpace (sp44) :=
  propLogic46 _ _ _ fact68 Shared02.fact160 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact855 : ¬(PrespectralSpace (sp44)) :=
  have _h1837 : Nonempty (sp65) := condition763
  have _h1838 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition839
  propLogic49 _ _ _ fact59 («conditional_rule.product-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact856 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  have _h1841 : Nonempty (sp65) := condition763
  have _h1842 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition839
  propLogic45 _ _ _ _ _ Shared03.fact603 («conditional_rule.product-coherent-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact857 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  have _h1845 : Nonempty (sp65) := condition763
  have _h1846 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition839
  propLogic49 _ _ _ fact82 («conditional_rule.product-noetherian» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact858 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1849 : Nonempty (sp65) := condition763
  have _h1850 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition839
  propLogic49 _ _ _ fact58 («conditional_rule.product-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact859 : ¬(Finite (sp44)) :=
  have _h1853 : Nonempty (sp65) := condition763
  have _h1854 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition839
  propLogic49 _ _ _ fact86 («conditional_rule.product-finite» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact860 : ¬(Countable (sp44)) :=
  have _h1857 : Nonempty (sp65) := condition763
  have _h1858 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition839
  propLogic49 _ _ _ fact91 («conditional_rule.product-countable» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact861 : ¬(FirstCountableTopology (sp44)) :=
  have _h1861 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition839
  propLogic12 _ _ fact96 («conditional_rule.product-first-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact862 : ¬(SecondCountableTopology (sp44)) :=
  have _h1864 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition839
  propLogic12 _ _ fact99 («conditional_rule.product-second-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact863 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic46 _ _ _ fact26 fact64 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
private theorem fact864 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic46 _ _ _ fact863 fact64 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact865 : BaireSpace (sp65) :=
  propLogic88 _ _ fact864 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact866 : BaireSpace (sp44) :=
  have _h1873 : Nonempty (sp65) := condition763
  have _h1874 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition839
  propLogic52 _ _ _ _ _ _ _ fact865 Shared02.fact160 Shared02.fact175 («conditional_rule.product-baire-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact867 : T0Space (sp44) :=
  propLogic46 _ _ _ fact104 Shared03.fact637 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact868 : TopologyByExample.TDSpace (sp54) :=
  propLogic47 _ _ fact29 («conditional_rule.open-extension-t-d» (X := (sp65)))
private theorem fact869 : ¬(T1Space (sp54)) :=
  have _h1881 : Nonempty (sp65) := condition763
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact870 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1884 : Nonempty (sp65) := condition763
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact871 : ¬(T2Space (sp54)) :=
  have _h1887 : Nonempty (sp65) := condition763
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact872 : TopologyByExample.DSpace (sp54) :=
  propLogic47 _ _ fact843 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact873 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic40 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact874 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic47 _ _ fact873 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact875 : TopologyByExample.SoberSpace (sp54) :=
  propLogic47 _ _ fact845 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact876 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic42 _ _ fact47 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact877 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic42 _ _ fact49 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact878 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic42 _ _ fact60 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact879 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic42 _ _ fact62 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact880 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic47 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact881 : CompactSpace (sp54) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact882 : LocallyCompactSpace (sp54) :=
  propLogic47 _ _ fact68 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact883 : ¬(PrespectralSpace (sp54)) :=
  propLogic42 _ _ fact59 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact884 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic34 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact885 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic47 _ _ fact884 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact886 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic42 _ _ fact82 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact887 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1920 : Nonempty (sp65) := condition763
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact888 : ¬(Finite (sp54)) :=
  propLogic42 _ _ fact86 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact889 : ¬(Countable (sp54)) :=
  propLogic42 _ _ fact91 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact890 : ¬(FirstCountableTopology (sp54)) :=
  propLogic42 _ _ fact96 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact891 : ¬(SecondCountableTopology (sp54)) :=
  propLogic42 _ _ fact99 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact892 : BaireSpace (sp54) :=
  propLogic47 _ _ fact865 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact893 : T0Space (sp54) :=
  propLogic47 _ _ fact104 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact894 : T2Space (sp65) :=
  propLogic107 _ _ _ fact26 fact64 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact895 : TopologyByExample.TDSpace (sp16) :=
  propLogic47 _ _ Shared03.fact815 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition896 : Nonempty TopologyByExample.LongRay := by
  have h1940 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1940
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition897 : Nonempty ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := by
  have h1941 : Nonempty TopologyByExample.LongRay := condition896
  let : Nonempty TopologyByExample.LongRay := h1941
  have h1939 : Nonempty ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := inferInstance
  exact h1939
private theorem fact898 : ¬(T1Space (sp16)) :=
  have _h1942 : Nonempty ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition897
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact899 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1945 : Nonempty ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition897
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact900 : ¬(T2Space (sp16)) :=
  have _h1948 : Nonempty ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition897
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact901 : TopologyByExample.DSpace (sp16) :=
  propLogic47 _ _ Shared03.fact802 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact902 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic42 _ _ Shared03.fact818 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact903 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic42 _ _ Shared03.fact814 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact904 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic95 _ _ Shared03.fact776 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact905 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic96 _ _ _ Shared03.fact811 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact906 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic42 _ _ Shared03.fact784 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact907 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic42 _ _ Shared03.fact787 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact908 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic47 _ _ Shared03.fact796 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact909 : ¬(CompactSpace (sp16)) :=
  propLogic42 _ _ Shared03.fact790 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact910 : LocallyCompactSpace (sp16) :=
  propLogic47 _ _ Shared03.fact807 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact911 : ¬(PrespectralSpace (sp16)) :=
  propLogic42 _ _ Shared03.fact791 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact912 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic42 _ _ Shared03.fact788 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact913 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic42 _ _ Shared03.fact809 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact914 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1977 : Nonempty ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition897
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact915 : ¬(Finite (sp16)) :=
  propLogic42 _ _ Shared03.fact804 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact916 : ¬(Countable (sp16)) :=
  propLogic42 _ _ Shared03.fact800 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact917 : FirstCountableTopology (sp16) :=
  propLogic47 _ _ Shared03.fact806 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact918 : ¬(SecondCountableTopology (sp16)) :=
  propLogic42 _ _ Shared03.fact813 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact919 : BaireSpace (sp16) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact920 : T0Space (sp16) :=
  propLogic47 _ _ Shared03.fact817 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact921 : TopologyByExample.TDSpace (sp61) :=
  propLogic15 _ _ Shared03.fact785 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact922 : ¬(T1Space (sp61)) :=
  have _h1994 : Nonempty TopologyByExample.LongRay := condition896
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact923 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1997 : Nonempty TopologyByExample.LongRay := condition896
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact924 : ¬(T2Space (sp61)) :=
  have _h2000 : Nonempty TopologyByExample.LongRay := condition896
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact925 : TopologyByExample.DSpace (sp61) :=
  propLogic15 _ _ Shared03.fact801 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact926 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic15 _ _ Shared02.fact128 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact927 : TopologyByExample.SoberSpace (sp61) :=
  propLogic15 _ _ Shared02.fact126 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact928 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic12 _ _ Shared03.fact775 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact929 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic97 _ _ _ Shared03.fact810 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact930 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic13 _ _ Shared03.fact783 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact931 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic13 _ _ Shared03.fact786 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact932 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic15 _ _ Shared03.fact795 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact933 : ¬(CompactSpace (sp61)) :=
  propLogic13 _ _ Shared03.fact789 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact934 : LocallyCompactSpace (sp61) :=
  propLogic15 _ _ Shared03.fact794 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact935 : ¬(PrespectralSpace (sp61)) :=
  propLogic13 _ _ Shared03.fact782 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact936 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic15 _ _ Shared02.fact113 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact937 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic13 _ _ Shared03.fact808 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact938 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h2029 : Nonempty TopologyByExample.LongRay := condition896
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact939 : ¬(Finite (sp61)) :=
  propLogic13 _ _ Shared03.fact803 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact940 : ¬(Countable (sp61)) :=
  propLogic13 _ _ Shared03.fact799 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact941 : FirstCountableTopology (sp61) :=
  propLogic15 _ _ Shared03.fact805 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact942 : ¬(SecondCountableTopology (sp61)) :=
  propLogic13 _ _ Shared03.fact812 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact943 : BaireSpace (sp61) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact944 : T0Space (sp61) :=
  propLogic15 _ _ Shared03.fact816 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact945 : TopologyByExample.TDSpace (sp62) :=
  propLogic47 _ _ Shared03.fact785 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact946 : ¬(T1Space (sp62)) :=
  have _h2046 : Nonempty TopologyByExample.LongRay := condition896
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact947 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h2049 : Nonempty TopologyByExample.LongRay := condition896
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact948 : ¬(T2Space (sp62)) :=
  have _h2052 : Nonempty TopologyByExample.LongRay := condition896
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact949 : TopologyByExample.DSpace (sp62) :=
  propLogic47 _ _ Shared03.fact801 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact950 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic47 _ _ Shared02.fact128 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact951 : TopologyByExample.SoberSpace (sp62) :=
  propLogic47 _ _ Shared02.fact126 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact952 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic42 _ _ Shared03.fact775 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact953 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic42 _ _ Shared03.fact810 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact954 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic42 _ _ Shared03.fact783 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact955 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic42 _ _ Shared03.fact786 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact956 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic47 _ _ Shared03.fact795 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact957 : CompactSpace (sp62) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact958 : LocallyCompactSpace (sp62) :=
  propLogic47 _ _ Shared03.fact794 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact959 : ¬(PrespectralSpace (sp62)) :=
  propLogic42 _ _ Shared03.fact782 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact960 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic47 _ _ Shared02.fact113 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact961 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic42 _ _ Shared03.fact808 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact962 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2081 : Nonempty TopologyByExample.LongRay := condition896
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact963 : ¬(Finite (sp62)) :=
  propLogic42 _ _ Shared03.fact803 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact964 : ¬(Countable (sp62)) :=
  propLogic42 _ _ Shared03.fact799 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact965 : FirstCountableTopology (sp62) :=
  propLogic47 _ _ Shared03.fact805 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact966 : ¬(SecondCountableTopology (sp62)) :=
  propLogic42 _ _ Shared03.fact812 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact967 : BaireSpace (sp62) :=
  propLogic47 _ _ Shared02.fact110 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact968 : T0Space (sp62) :=
  propLogic47 _ _ Shared03.fact816 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact969 : TopologyByExample.TDSpace (sp26) :=
  propLogic70 _ _ _ Shared00.fact261 Shared01.fact611 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact970 : ¬(T1Space (sp26)) :=
  propLogic61 _ _ _ Shared01.fact614 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact971 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic61 _ _ _ Shared01.fact602 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact972 : ¬(T2Space (sp26)) :=
  propLogic61 _ _ _ Shared01.fact615 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact973 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic61 _ _ _ Shared01.fact598 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact974 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic61 _ _ _ Shared01.fact616 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact975 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic61 _ _ _ Shared01.fact609 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact976 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic58 _ _ _ Shared00.fact234 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact977 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic58 _ _ _ Shared00.fact262 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact978 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic58 _ _ _ Shared00.fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact979 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic58 _ _ _ Shared00.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact980 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic58 _ _ _ Shared00.fact251 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact981 : ¬(CompactSpace (sp26)) :=
  propLogic58 _ _ _ Shared00.fact246 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact982 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic58 _ _ _ Shared00.fact238 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact983 : ¬(PrespectralSpace (sp26)) :=
  propLogic58 _ _ _ Shared00.fact247 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact984 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic61 _ _ _ Shared01.fact596 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact985 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic58 _ _ _ Shared00.fact260 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact986 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic58 _ _ _ Shared00.fact265 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact987 : ¬(Finite (sp26)) :=
  propLogic58 _ _ _ Shared00.fact257 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact988 : ¬(Countable (sp26)) :=
  propLogic58 _ _ _ Shared00.fact254 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact989 : FirstCountableTopology (sp26) :=
  propLogic70 _ _ _ Shared00.fact259 Shared01.fact601 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact990 : SecondCountableTopology (sp26) :=
  propLogic70 _ _ _ Shared00.fact258 Shared01.fact605 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact991 : BaireSpace (sp26) :=
  propLogic70 _ _ _ Shared00.fact241 Shared01.fact595 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact992 : T0Space (sp26) :=
  propLogic70 _ _ _ Shared00.fact263 Shared01.fact612 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact993 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic61 _ _ _ Shared02.fact715 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact994 : ¬(T1Space (sp34)) :=
  propLogic61 _ _ _ Shared02.fact719 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact995 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic61 _ _ _ Shared02.fact708 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact996 : ¬(T2Space (sp34)) :=
  propLogic61 _ _ _ Shared02.fact721 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact997 : TopologyByExample.DSpace (sp34) :=
  propLogic70 _ _ _ Shared00.fact255 Shared02.fact699 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact998 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic70 _ _ _ Shared00.fact264 Shared02.fact722 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact999 : TopologyByExample.SoberSpace (sp34) :=
  propLogic70 _ _ _ Shared00.fact250 Shared02.fact714 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1000 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic58 _ _ _ Shared00.fact234 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1001 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic58 _ _ _ Shared00.fact262 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1002 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic58 _ _ _ Shared00.fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1003 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic58 _ _ _ Shared00.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1004 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic58 _ _ _ Shared00.fact251 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1005 : ¬(CompactSpace (sp34)) :=
  propLogic58 _ _ _ Shared00.fact246 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1006 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic58 _ _ _ Shared00.fact238 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1007 : ¬(PrespectralSpace (sp34)) :=
  propLogic58 _ _ _ Shared00.fact247 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1008 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic61 _ _ _ Shared02.fact688 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1009 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic58 _ _ _ Shared00.fact260 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1010 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic58 _ _ _ Shared00.fact265 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1011 : ¬(Finite (sp34)) :=
  propLogic58 _ _ _ Shared00.fact257 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1012 : ¬(Countable (sp34)) :=
  propLogic58 _ _ _ Shared00.fact254 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1013 : FirstCountableTopology (sp34) :=
  propLogic70 _ _ _ Shared00.fact259 Shared02.fact705 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1014 : SecondCountableTopology (sp34) :=
  propLogic70 _ _ _ Shared00.fact258 Shared02.fact712 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1015 : BaireSpace (sp34) :=
  propLogic70 _ _ _ Shared00.fact241 Shared02.fact681 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1016 : T0Space (sp34) :=
  propLogic70 _ _ _ Shared00.fact263 Shared02.fact717 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1017 : TopologyByExample.TDSpace (sp7) :=
  propLogic47 _ _ fact969 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1018 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2196 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1019 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2197 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1018
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2197
  have h2198 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition298
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2198
  have h2195 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1020 : Nonempty (sp26) := by
  have h2199 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1019
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2199
  have h2194 : Nonempty (sp26) := inferInstance
  exact h2194
private theorem fact1021 : ¬(T1Space (sp7)) :=
  have _h2200 : Nonempty (sp26) := condition1020
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact1022 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2203 : Nonempty (sp26) := condition1020
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact1023 : ¬(T2Space (sp7)) :=
  have _h2206 : Nonempty (sp26) := condition1020
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact1024 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic42 _ _ fact973 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact1025 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic42 _ _ fact974 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact1026 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic42 _ _ fact975 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact1027 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic42 _ _ fact976 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact1028 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic42 _ _ fact977 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact1029 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic42 _ _ fact978 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact1030 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic42 _ _ fact979 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact1031 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic42 _ _ fact980 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact1032 : CompactSpace (sp7) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact1033 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic42 _ _ fact982 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact1034 : ¬(PrespectralSpace (sp7)) :=
  propLogic42 _ _ fact983 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact1035 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic42 _ _ fact984 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact1036 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic42 _ _ fact985 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact1037 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2235 : Nonempty (sp26) := condition1020
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact1038 : ¬(Finite (sp7)) :=
  propLogic42 _ _ fact987 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact1039 : ¬(Countable (sp7)) :=
  propLogic42 _ _ fact988 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact1040 : FirstCountableTopology (sp7) :=
  propLogic47 _ _ fact989 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact1041 : SecondCountableTopology (sp7) :=
  propLogic47 _ _ fact990 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact1042 : BaireSpace (sp7) :=
  propLogic47 _ _ fact991 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact1043 : T0Space (sp7) :=
  propLogic47 _ _ fact992 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact1044 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic42 _ _ fact993 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1045 : Nonempty TopologyByExample.Telophase := by
  have h2254 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1046 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2255 : Nonempty TopologyByExample.Telophase := condition1045
  let : Nonempty TopologyByExample.Telophase := h2255
  have h2256 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  let : Nonempty TopologyByExample.NatTopScottSpace := h2256
  have h2253 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1047 : Nonempty (sp34) := by
  have h2257 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1046
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2257
  have h2252 : Nonempty (sp34) := inferInstance
  exact h2252
private theorem fact1048 : ¬(T1Space (sp13)) :=
  have _h2258 : Nonempty (sp34) := condition1047
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact1049 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2261 : Nonempty (sp34) := condition1047
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact1050 : ¬(T2Space (sp13)) :=
  have _h2264 : Nonempty (sp34) := condition1047
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact1051 : TopologyByExample.DSpace (sp13) :=
  propLogic47 _ _ fact997 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact1052 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic47 _ _ fact998 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact1053 : TopologyByExample.SoberSpace (sp13) :=
  propLogic47 _ _ fact999 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact1054 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic42 _ _ fact1000 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact1055 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic42 _ _ fact1001 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact1056 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic42 _ _ fact1002 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact1057 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic42 _ _ fact1003 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact1058 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic42 _ _ fact1004 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact1059 : CompactSpace (sp13) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact1060 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic42 _ _ fact1006 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact1061 : ¬(PrespectralSpace (sp13)) :=
  propLogic42 _ _ fact1007 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact1062 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic42 _ _ fact1008 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact1063 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic42 _ _ fact1009 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact1064 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2293 : Nonempty (sp34) := condition1047
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1065 : ¬(Finite (sp13)) :=
  propLogic42 _ _ fact1011 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact1066 : ¬(Countable (sp13)) :=
  propLogic42 _ _ fact1012 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact1067 : FirstCountableTopology (sp13) :=
  propLogic47 _ _ fact1013 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact1068 : SecondCountableTopology (sp13) :=
  propLogic47 _ _ fact1014 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact1069 : BaireSpace (sp13) :=
  propLogic47 _ _ fact1015 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact1070 : T0Space (sp13) :=
  propLogic47 _ _ fact1016 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact1071 : TopologyByExample.TDSpace (sp28) :=
  propLogic47 _ _ fact30 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1072 : Nonempty (sp50) := by
  have h2311 : Nonempty (sp66) := condition32
  let : Nonempty (sp66) := h2311
  have h2312 : Nonempty TopologyByExample.NatUpperSpace := condition33
  let : Nonempty TopologyByExample.NatUpperSpace := h2312
  have h2310 : Nonempty (sp50) := inferInstance
  exact h2310
private theorem fact1073 : ¬(T1Space (sp28)) :=
  have _h2313 : Nonempty (sp50) := condition1072
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1074 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2316 : Nonempty (sp50) := condition1072
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1075 : ¬(T2Space (sp28)) :=
  have _h2319 : Nonempty (sp50) := condition1072
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1076 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic42 _ _ fact40 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1077 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic42 _ _ fact42 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1078 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic42 _ _ fact44 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1079 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic95 _ _ fact198 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1080 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic96 _ _ _ fact199 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1081 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic42 _ _ fact200 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1082 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic42 _ _ fact201 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1083 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic47 _ _ fact70 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1084 : ¬(CompactSpace (sp28)) :=
  propLogic42 _ _ fact72 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1085 : LocallyCompactSpace (sp28) :=
  propLogic47 _ _ fact74 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1086 : ¬(PrespectralSpace (sp28)) :=
  propLogic42 _ _ fact202 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1087 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic42 _ _ fact77 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1088 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic42 _ _ fact203 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1089 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2348 : Nonempty (sp50) := condition1072
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1090 : ¬(Finite (sp28)) :=
  propLogic42 _ _ fact205 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1091 : ¬(Countable (sp28)) :=
  propLogic42 _ _ fact206 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1092 : FirstCountableTopology (sp28) :=
  propLogic47 _ _ fact208 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1093 : SecondCountableTopology (sp28) :=
  propLogic47 _ _ fact210 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1094 : BaireSpace (sp28) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1095 : T0Space (sp28) :=
  propLogic47 _ _ fact105 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1096 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic42 _ _ fact211 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1097 : Nonempty (sp32) := by
  have h2366 : Nonempty (sp66) := condition32
  let : Nonempty (sp66) := h2366
  have h2365 : Nonempty (sp32) := inferInstance
  exact h2365
private theorem fact1098 : ¬(T1Space (sp10)) :=
  have _h2367 : Nonempty (sp32) := condition1097
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1099 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2370 : Nonempty (sp32) := condition1097
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1100 : ¬(T2Space (sp10)) :=
  have _h2373 : Nonempty (sp32) := condition1097
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1101 : TopologyByExample.DSpace (sp10) :=
  propLogic47 _ _ fact215 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1102 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic42 _ _ fact216 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1103 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic42 _ _ fact217 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1104 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic95 _ _ fact218 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1105 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic96 _ _ _ fact219 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1106 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic42 _ _ fact220 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1107 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic42 _ _ fact221 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1108 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic47 _ _ fact222 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1109 : ¬(CompactSpace (sp10)) :=
  propLogic42 _ _ fact223 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1110 : LocallyCompactSpace (sp10) :=
  propLogic47 _ _ fact224 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1111 : ¬(PrespectralSpace (sp10)) :=
  propLogic42 _ _ fact225 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1112 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic42 _ _ fact226 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1113 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic42 _ _ fact227 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1114 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2402 : Nonempty (sp32) := condition1097
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1115 : ¬(Finite (sp10)) :=
  propLogic42 _ _ fact229 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1116 : ¬(Countable (sp10)) :=
  propLogic42 _ _ fact230 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1117 : FirstCountableTopology (sp10) :=
  propLogic47 _ _ fact231 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1118 : SecondCountableTopology (sp10) :=
  propLogic47 _ _ fact232 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1119 : BaireSpace (sp10) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1120 : T0Space (sp10) :=
  propLogic47 _ _ fact234 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1121 : ¬(TopologyByExample.TDSpace (sp48)) :=
  have _h2417 : Nonempty (sp66) := condition32
  have _h2418 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  propLogic41 _ _ _ Shared03.fact352 («conditional_rule.product-t-d» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1122 : ¬(T1Space (sp48)) :=
  have _h2421 : Nonempty (sp66) := condition32
  have _h2422 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  propLogic41 _ _ _ Shared03.fact680 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1123 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2425 : Nonempty (sp66) := condition32
  have _h2426 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  propLogic51 _ _ _ Shared03.fact191 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1124 : ¬(T2Space (sp48)) :=
  have _h2429 : Nonempty (sp66) := condition32
  have _h2430 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  propLogic49 _ _ _ Shared03.fact195 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1125 : TopologyByExample.DSpace (sp48) :=
  propLogic46 _ _ _ Shared03.fact188 Shared03.fact364 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1126 : TopologyByExample.SoberSpace (sp48) :=
  propLogic46 _ _ _ Shared03.fact193 Shared03.fact365 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1127 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic2 _ _ fact1126 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact1128 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h2439 : Nonempty (sp66) := condition32
  have _h2440 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  propLogic49 _ _ _ Shared03.fact172 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1129 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h2443 : Nonempty (sp66) := condition32
  have _h2444 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  propLogic50 _ _ _ _ _ Shared03.fact192 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1130 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h2447 : Nonempty (sp66) := condition32
  have _h2448 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  propLogic49 _ _ _ Shared03.fact171 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1131 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h2451 : Nonempty (sp66) := condition32
  have _h2452 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  propLogic49 _ _ _ Shared03.fact177 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1132 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic46 _ _ _ Shared03.fact185 Shared03.fact382 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1133 : ¬(CompactSpace (sp48)) :=
  have _h2457 : Nonempty (sp66) := condition32
  have _h2458 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  propLogic49 _ _ _ Shared03.fact181 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1134 : LocallyCompactSpace (sp48) :=
  propLogic46 _ _ _ Shared03.fact184 Shared03.fact363 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1135 : ¬(PrespectralSpace (sp48)) :=
  have _h2463 : Nonempty (sp66) := condition32
  have _h2464 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  propLogic49 _ _ _ Shared03.fact170 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1136 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h2467 : Nonempty (sp66) := condition32
  have _h2468 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  propLogic71 _ _ _ _ _ Shared03.fact178 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1137 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h2471 : Nonempty (sp66) := condition32
  have _h2472 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  propLogic49 _ _ _ Shared03.fact189 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1138 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2475 : Nonempty (sp66) := condition32
  have _h2476 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  propLogic49 _ _ _ Shared03.fact196 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1139 : ¬(Finite (sp48)) :=
  have _h2479 : Nonempty (sp66) := condition32
  have _h2480 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  propLogic49 _ _ _ Shared03.fact190 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1140 : ¬(Countable (sp48)) :=
  have _h2483 : Nonempty (sp66) := condition32
  have _h2484 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  propLogic49 _ _ _ Shared03.fact187 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1141 : FirstCountableTopology (sp48) :=
  propLogic46 _ _ _ fact207 Shared03.fact395 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1142 : SecondCountableTopology (sp48) :=
  propLogic46 _ _ _ fact209 Shared03.fact394 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1143 : BaireSpace (sp48) :=
  have _h2491 : Nonempty (sp66) := condition32
  have _h2492 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  propLogic52 _ _ _ _ _ _ _ Shared03.fact174 Shared03.fact363 Shared03.fact366 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1144 : T0Space (sp48) :=
  propLogic46 _ _ _ Shared03.fact194 Shared03.fact351 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1145 : TopologyByExample.TDSpace (sp52) :=
  propLogic15 _ _ Shared03.fact176 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1146 : ¬(T1Space (sp52)) :=
  have _h2499 : Nonempty (sp66) := condition32
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1147 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h2502 : Nonempty (sp66) := condition32
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1148 : ¬(T2Space (sp52)) :=
  have _h2505 : Nonempty (sp66) := condition32
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1149 : TopologyByExample.DSpace (sp52) :=
  propLogic15 _ _ Shared03.fact188 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1150 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic15 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1151 : TopologyByExample.SoberSpace (sp52) :=
  propLogic15 _ _ Shared03.fact193 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1152 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic12 _ _ Shared03.fact172 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1153 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic97 _ _ _ Shared03.fact192 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1154 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic13 _ _ Shared03.fact171 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1155 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic13 _ _ Shared03.fact177 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1156 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic15 _ _ Shared03.fact185 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1157 : ¬(CompactSpace (sp52)) :=
  propLogic13 _ _ Shared03.fact181 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1158 : LocallyCompactSpace (sp52) :=
  propLogic15 _ _ Shared03.fact184 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1159 : ¬(PrespectralSpace (sp52)) :=
  propLogic13 _ _ Shared03.fact170 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1160 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic13 _ _ Shared03.fact178 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1161 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic13 _ _ Shared03.fact189 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1162 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2534 : Nonempty (sp66) := condition32
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1163 : ¬(Finite (sp52)) :=
  propLogic13 _ _ Shared03.fact190 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1164 : ¬(Countable (sp52)) :=
  propLogic13 _ _ Shared03.fact187 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1165 : FirstCountableTopology (sp52) :=
  propLogic15 _ _ fact207 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1166 : SecondCountableTopology (sp52) :=
  propLogic15 _ _ fact209 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1167 : BaireSpace (sp52) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1168 : T0Space (sp52) :=
  propLogic15 _ _ Shared03.fact194 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1169 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic42 _ _ fact283 («conditional_rule.closed-extension-t-d» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1170 : Nonempty (sp9) := by
  have h2552 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition468
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2552
  have h2551 : Nonempty (sp9) := inferInstance
  exact h2551
private theorem fact1171 : ¬(T1Space (sp0)) :=
  have _h2553 : Nonempty (sp9) := condition1170
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp9)))
private theorem fact1172 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2556 : Nonempty (sp9) := condition1170
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp9)))
private theorem fact1173 : ¬(T2Space (sp0)) :=
  have _h2559 : Nonempty (sp9) := condition1170
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp9)))
private theorem fact1174 : TopologyByExample.DSpace (sp0) :=
  propLogic47 _ _ fact288 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1175 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic42 _ _ fact289 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1176 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic42 _ _ fact290 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1177 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic95 _ _ fact291 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1178 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic96 _ _ _ fact292 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1179 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic42 _ _ fact293 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1180 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic42 _ _ fact294 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1181 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic47 _ _ fact296 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1182 : ¬(CompactSpace (sp0)) :=
  propLogic42 _ _ fact300 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1183 : LocallyCompactSpace (sp0) :=
  propLogic47 _ _ fact302 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1184 : PrespectralSpace (sp0) :=
  propLogic47 _ _ fact304 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1185 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic42 _ _ fact306 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1186 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic42 _ _ fact308 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1187 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2588 : Nonempty (sp9) := condition1170
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact1188 : ¬(Finite (sp0)) :=
  propLogic42 _ _ fact310 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1189 : ¬(Countable (sp0)) :=
  propLogic42 _ _ fact312 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1190 : FirstCountableTopology (sp0) :=
  propLogic47 _ _ fact314 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1191 : SecondCountableTopology (sp0) :=
  propLogic47 _ _ fact316 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1192 : BaireSpace (sp0) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1193 : T0Space (sp0) :=
  propLogic47 _ _ fact319 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1194 : TopologyByExample.TDSpace (sp12) :=
  propLogic47 _ _ fact320 («conditional_rule.closed-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1195 : Nonempty (sp35) := by
  have h2606 : Nonempty TopologyByExample.KhalimskyLine := condition297
  let : Nonempty TopologyByExample.KhalimskyLine := h2606
  have h2605 : Nonempty (sp35) := inferInstance
  exact h2605
private theorem fact1196 : ¬(T1Space (sp12)) :=
  have _h2607 : Nonempty (sp35) := condition1195
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1197 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2610 : Nonempty (sp35) := condition1195
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1198 : ¬(T2Space (sp12)) :=
  have _h2613 : Nonempty (sp35) := condition1195
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1199 : TopologyByExample.DSpace (sp12) :=
  propLogic47 _ _ fact324 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1200 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic42 _ _ fact325 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1201 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic42 _ _ fact326 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1202 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic95 _ _ fact327 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1203 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic96 _ _ _ fact328 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1204 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic42 _ _ fact329 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1205 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic42 _ _ fact330 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1206 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic47 _ _ fact331 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1207 : ¬(CompactSpace (sp12)) :=
  propLogic42 _ _ fact332 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1208 : LocallyCompactSpace (sp12) :=
  propLogic47 _ _ fact333 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1209 : PrespectralSpace (sp12) :=
  propLogic47 _ _ fact334 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1210 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic42 _ _ fact335 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1211 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic42 _ _ fact336 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1212 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2642 : Nonempty (sp35) := condition1195
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1213 : ¬(Finite (sp12)) :=
  propLogic42 _ _ fact338 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1214 : ¬(Countable (sp12)) :=
  propLogic42 _ _ fact339 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1215 : FirstCountableTopology (sp12) :=
  propLogic47 _ _ fact340 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1216 : SecondCountableTopology (sp12) :=
  propLogic47 _ _ fact341 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1217 : BaireSpace (sp12) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1218 : T0Space (sp12) :=
  propLogic47 _ _ fact343 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1219 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic84 _ _ _ Shared03.fact352 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1220 : ¬(T1Space (sp25)) :=
  propLogic84 _ _ _ Shared03.fact680 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1221 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic84 _ _ _ Shared03.fact667 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1222 : ¬(T2Space (sp25)) :=
  propLogic84 _ _ _ Shared03.fact682 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1223 : TopologyByExample.DSpace (sp25) :=
  propLogic86 _ _ _ Shared03.fact364 fact287 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1224 : TopologyByExample.SoberSpace (sp49) :=
  propLogic60 _ _ _ Shared03.fact162 Shared03.fact545 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1225 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic2 _ _ fact1224 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact1226 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic86 _ _ _ Shared03.fact366 fact1225 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1227 : TopologyByExample.SoberSpace (sp25) :=
  propLogic86 _ _ _ Shared03.fact365 fact1224 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1228 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic84 _ _ _ Shared03.fact353 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1229 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h2678 : Nonempty TopologyByExample.KhalimskyLine := condition297
  have _h2679 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition298
  propLogic66 _ _ _ _ _ Shared03.fact524 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1230 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic85 _ _ _ fact1229 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1231 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h2684 : Nonempty TopologyByExample.KhalimskyLine := condition297
  have _h2685 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition298
  propLogic61 _ _ _ Shared03.fact484 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1232 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic85 _ _ _ fact1231 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1233 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h2690 : Nonempty TopologyByExample.KhalimskyLine := condition297
  have _h2691 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition298
  propLogic61 _ _ _ Shared03.fact483 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1234 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic85 _ _ _ fact1233 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1235 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic86 _ _ _ Shared03.fact382 fact295 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1236 : ¬(CompactSpace (sp25)) :=
  propLogic85 _ _ _ fact299 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1237 : LocallyCompactSpace (sp25) :=
  propLogic86 _ _ _ Shared03.fact363 fact301 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1238 : PrespectralSpace (sp25) :=
  propLogic86 _ _ _ Shared03.fact378 fact303 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1239 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic85 _ _ _ fact305 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1240 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic85 _ _ _ fact307 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1241 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic84 _ _ _ Shared03.fact686 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1242 : ¬(Finite (sp25)) :=
  propLogic84 _ _ _ Shared03.fact663 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1243 : ¬(Countable (sp25)) :=
  propLogic85 _ _ _ fact311 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1244 : FirstCountableTopology (sp25) :=
  propLogic86 _ _ _ Shared03.fact395 fact313 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1245 : SecondCountableTopology (sp25) :=
  propLogic86 _ _ _ Shared03.fact394 fact315 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1246 : BaireSpace (sp49) :=
  have _h2718 : Nonempty TopologyByExample.KhalimskyLine := condition297
  have _h2719 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition298
  propLogic56 _ _ _ _ _ _ _ Shared03.fact137 Shared03.fact504 Shared03.fact546 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1247 : BaireSpace (sp25) :=
  propLogic86 _ _ _ Shared03.fact819 fact1246 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1248 : T0Space (sp25) :=
  propLogic86 _ _ _ Shared03.fact351 fact318 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1249 : TopologyByExample.TDSpace (sp49) :=
  propLogic60 _ _ _ Shared03.fact165 Shared03.fact531 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1250 : ¬(T1Space (sp49)) :=
  have _h2727 : Nonempty TopologyByExample.KhalimskyLine := condition297
  have _h2728 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition298
  propLogic58 _ _ _ Shared03.fact167 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1251 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2731 : Nonempty TopologyByExample.KhalimskyLine := condition297
  have _h2732 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition298
  propLogic64 _ _ _ Shared03.fact519 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1252 : ¬(T2Space (sp49)) :=
  have _h2735 : Nonempty TopologyByExample.KhalimskyLine := condition297
  have _h2736 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition298
  propLogic61 _ _ _ Shared03.fact537 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1253 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h2739 : Nonempty TopologyByExample.KhalimskyLine := condition297
  have _h2740 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition298
  propLogic61 _ _ _ Shared03.fact479 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1254 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2743 : Nonempty TopologyByExample.KhalimskyLine := condition297
  have _h2744 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition298
  propLogic61 _ _ _ Shared03.fact477 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1255 : ¬(Finite (sp49)) :=
  have _h2747 : Nonempty TopologyByExample.KhalimskyLine := condition297
  have _h2748 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition298
  propLogic61 _ _ _ Shared03.fact512 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1256 : TopologyByExample.TDSpace (sp55) :=
  propLogic69 _ _ _ Shared00.fact261 Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1257 : ¬(T1Space (sp55)) :=
  propLogic41 _ _ _ Shared03.fact256 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1258 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact249 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1259 : ¬(T2Space (sp55)) :=
  propLogic41 _ _ _ Shared03.fact257 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1260 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact246 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1261 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact253 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1262 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact254 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1263 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic49 _ _ _ Shared00.fact234 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1264 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic49 _ _ _ Shared00.fact262 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1265 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic49 _ _ _ Shared00.fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1266 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic49 _ _ _ Shared00.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1267 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic49 _ _ _ Shared00.fact251 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1268 : ¬(CompactSpace (sp55)) :=
  propLogic49 _ _ _ Shared00.fact246 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1269 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic49 _ _ _ Shared00.fact238 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1270 : ¬(PrespectralSpace (sp55)) :=
  propLogic49 _ _ _ Shared00.fact247 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1271 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic69 _ _ _ Shared00.fact243 Shared03.fact240 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1272 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic49 _ _ _ Shared00.fact260 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1273 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic49 _ _ _ Shared00.fact265 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1274 : ¬(Finite (sp55)) :=
  propLogic49 _ _ _ Shared00.fact257 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1275 : ¬(Countable (sp55)) :=
  propLogic49 _ _ _ Shared00.fact254 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1276 : FirstCountableTopology (sp55) :=
  propLogic69 _ _ _ Shared00.fact259 Shared03.fact248 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1277 : SecondCountableTopology (sp55) :=
  propLogic69 _ _ _ Shared00.fact258 Shared03.fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1278 : BaireSpace (sp55) :=
  propLogic69 _ _ _ Shared00.fact241 Shared03.fact237 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1279 : T0Space (sp55) :=
  propLogic69 _ _ _ Shared00.fact263 Shared03.fact252 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1280 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic42 _ _ fact368 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact1281 : ¬(T1Space (sp19)) :=
  have _h2801 : Nonempty (sp40) := condition469
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1282 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2804 : Nonempty (sp40) := condition469
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1283 : ¬(T2Space (sp19)) :=
  have _h2807 : Nonempty (sp40) := condition469
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1284 : TopologyByExample.DSpace (sp19) :=
  propLogic47 _ _ fact372 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1285 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic42 _ _ fact373 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1286 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic42 _ _ fact374 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1287 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic95 _ _ fact375 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1288 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic96 _ _ _ fact376 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1289 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic42 _ _ fact377 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1290 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic42 _ _ fact378 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1291 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic42 _ _ fact379 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1292 : ¬(CompactSpace (sp19)) :=
  propLogic42 _ _ fact380 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1293 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic42 _ _ fact381 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1294 : ¬(PrespectralSpace (sp19)) :=
  propLogic42 _ _ fact382 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1295 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic47 _ _ fact383 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1296 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic42 _ _ fact384 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1297 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2836 : Nonempty (sp40) := condition469
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1298 : ¬(Finite (sp19)) :=
  propLogic42 _ _ fact386 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1299 : ¬(Countable (sp19)) :=
  propLogic42 _ _ fact387 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1300 : FirstCountableTopology (sp19) :=
  propLogic47 _ _ fact388 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1301 : SecondCountableTopology (sp19) :=
  propLogic47 _ _ fact389 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1302 : BaireSpace (sp19) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1303 : T0Space (sp19) :=
  propLogic47 _ _ fact391 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1304 : TopologyByExample.TDSpace (sp45) :=
  propLogic47 _ _ fact416 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1305 : ¬(T1Space (sp45)) :=
  have _h2853 : Nonempty (sp64) := condition494
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1306 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h2856 : Nonempty (sp64) := condition494
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1307 : ¬(T2Space (sp45)) :=
  have _h2859 : Nonempty (sp64) := condition494
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1308 : TopologyByExample.DSpace (sp45) :=
  propLogic47 _ _ fact420 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1309 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic42 _ _ fact421 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1310 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic42 _ _ fact422 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1311 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic95 _ _ fact423 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1312 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic96 _ _ _ fact424 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1313 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic42 _ _ fact425 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1314 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic42 _ _ fact426 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1315 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic42 _ _ fact427 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1316 : ¬(CompactSpace (sp45)) :=
  propLogic42 _ _ fact428 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1317 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic42 _ _ fact429 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1318 : ¬(PrespectralSpace (sp45)) :=
  propLogic42 _ _ fact430 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1319 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic47 _ _ fact431 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1320 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic42 _ _ fact432 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1321 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2888 : Nonempty (sp64) := condition494
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1322 : ¬(Finite (sp45)) :=
  propLogic42 _ _ fact434 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1323 : ¬(Countable (sp45)) :=
  propLogic42 _ _ fact435 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1324 : FirstCountableTopology (sp45) :=
  propLogic47 _ _ fact436 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1325 : SecondCountableTopology (sp45) :=
  propLogic47 _ _ fact437 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1326 : BaireSpace (sp45) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1327 : T0Space (sp45) :=
  propLogic47 _ _ fact439 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1328 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic41 _ _ _ Shared03.fact352 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1329 : ¬(T1Space (sp57)) :=
  propLogic41 _ _ _ Shared03.fact680 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1330 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic41 _ _ _ Shared03.fact667 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1331 : ¬(T2Space (sp57)) :=
  propLogic41 _ _ _ Shared03.fact682 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1332 : TopologyByExample.DSpace (sp57) :=
  propLogic69 _ _ _ Shared00.fact255 Shared03.fact364 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1333 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic69 _ _ _ Shared00.fact264 Shared03.fact366 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1334 : TopologyByExample.SoberSpace (sp57) :=
  propLogic69 _ _ _ Shared00.fact250 Shared03.fact365 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1335 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic49 _ _ _ Shared00.fact234 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1336 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic49 _ _ _ Shared00.fact262 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1337 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic49 _ _ _ Shared00.fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1338 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic49 _ _ _ Shared00.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1339 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic49 _ _ _ Shared00.fact251 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1340 : ¬(CompactSpace (sp57)) :=
  propLogic49 _ _ _ Shared00.fact246 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1341 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic49 _ _ _ Shared00.fact238 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1342 : ¬(PrespectralSpace (sp57)) :=
  propLogic49 _ _ _ Shared00.fact247 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1343 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic69 _ _ _ Shared00.fact243 Shared03.fact821 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1344 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic49 _ _ _ Shared00.fact260 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1345 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic49 _ _ _ Shared00.fact265 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1346 : ¬(Finite (sp57)) :=
  propLogic49 _ _ _ Shared00.fact257 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1347 : ¬(Countable (sp57)) :=
  propLogic49 _ _ _ Shared00.fact254 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1348 : FirstCountableTopology (sp57) :=
  propLogic69 _ _ _ Shared00.fact259 Shared03.fact395 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1349 : SecondCountableTopology (sp57) :=
  propLogic69 _ _ _ Shared00.fact258 Shared03.fact394 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1350 : BaireSpace (sp57) :=
  propLogic69 _ _ _ Shared00.fact241 Shared03.fact819 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1351 : T0Space (sp57) :=
  propLogic69 _ _ _ Shared00.fact263 Shared03.fact351 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1352 : TopologyByExample.TDSpace (sp31) :=
  propLogic47 _ _ fact1256 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1353 : Nonempty (sp55) := by
  have h2954 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1018
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2954
  have h2953 : Nonempty (sp55) := inferInstance
  exact h2953
private theorem fact1354 : ¬(T1Space (sp31)) :=
  have _h2955 : Nonempty (sp55) := condition1353
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1355 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2958 : Nonempty (sp55) := condition1353
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1356 : ¬(T2Space (sp31)) :=
  have _h2961 : Nonempty (sp55) := condition1353
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1357 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic42 _ _ fact1260 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1358 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic42 _ _ fact1261 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1359 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic42 _ _ fact1262 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1360 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic42 _ _ fact1263 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1361 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic42 _ _ fact1264 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1362 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic42 _ _ fact1265 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1363 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic42 _ _ fact1266 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1364 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic42 _ _ fact1267 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1365 : CompactSpace (sp31) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1366 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic42 _ _ fact1269 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1367 : ¬(PrespectralSpace (sp31)) :=
  propLogic42 _ _ fact1270 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1368 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic47 _ _ fact1271 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1369 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic42 _ _ fact1272 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1370 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2990 : Nonempty (sp55) := condition1353
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1371 : ¬(Finite (sp31)) :=
  propLogic42 _ _ fact1274 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1372 : ¬(Countable (sp31)) :=
  propLogic42 _ _ fact1275 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1373 : FirstCountableTopology (sp31) :=
  propLogic47 _ _ fact1276 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1374 : SecondCountableTopology (sp31) :=
  propLogic47 _ _ fact1277 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1375 : BaireSpace (sp31) :=
  propLogic47 _ _ fact1278 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1376 : T0Space (sp31) :=
  propLogic47 _ _ fact1279 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1377 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic13 _ _ fact465 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact1378 : ¬(T1Space (sp4)) :=
  propLogic3 _ _ fact1377 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1379 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic13 _ _ fact474 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1380 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic0 _ _ fact1379 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp4)))
private theorem fact1381 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact1382 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h3017 : Nonempty (sp40) := condition469
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp40)))
private theorem fact1383 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic12 _ _ fact1382 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact1384 : ¬(T2Space (sp4)) :=
  propLogic26 _ _ _ fact1381 fact1383 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1385 : TopologyByExample.DSpace (sp4) :=
  propLogic15 _ _ fact473 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1386 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic13 _ _ fact475 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1387 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic12 _ _ fact476 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1388 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic97 _ _ _ fact477 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1389 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic13 _ _ fact478 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1390 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic13 _ _ fact479 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1391 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic13 _ _ fact480 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1392 : CompactSpace (sp4) :=
  propLogic15 _ _ fact481 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1393 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic13 _ _ fact482 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1394 : ¬(PrespectralSpace (sp4)) :=
  propLogic13 _ _ fact483 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1395 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic15 _ _ fact484 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1396 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic13 _ _ fact485 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1397 : PreconnectedSpace (sp4) :=
  propLogic1 _ _ fact1381 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1398 : ¬(IndiscreteTopology (sp4)) :=
  propLogic0 _ _ fact1396 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp4)))
private theorem fact1399 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic18 _ _ _ fact1397 fact1398 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1400 : ¬(Finite (sp4)) :=
  propLogic13 _ _ fact487 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1401 : ¬(Countable (sp4)) :=
  propLogic13 _ _ fact488 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1402 : FirstCountableTopology (sp4) :=
  propLogic15 _ _ fact489 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1403 : SecondCountableTopology (sp4) :=
  propLogic15 _ _ fact490 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1404 : BaireSpace (sp4) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1405 : T0Space (sp4) :=
  propLogic15 _ _ fact492 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1406 : TopologyByExample.TDSpace (sp23) :=
  propLogic15 _ _ fact493 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1407 : TopologyByExample.PathPreconnectedSpace (sp23) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp47)))
private theorem fact1408 : PreconnectedSpace (sp23) :=
  propLogic1 _ _ fact1407 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp23)))
private theorem fact1409 : TopologyByExample.HasIsolatedPoint (sp23) :=
  propLogic14 _ («conditional_rule.closed-extension-isolated-point» (X := (sp47)))
private theorem fact1410 : PreconnectedSpace (sp47) :=
  propLogic14 _ («conditional_rule.open-extension-connected» (X := (sp64)))
private theorem fact1411 : ¬(TotallyDisconnectedSpace (sp64)) :=
  propLogic61 _ _ _ Shared01.fact138 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1412 : ¬(TopologyByExample.HasDispersionPoint (sp47)) :=
  propLogic112 _ _ fact1411 («conditional_rule.open-extension-dispersion-point» (X := (sp64)))
private theorem fact1413 : ¬(CompletelyNormalSpace (sp64)) :=
  propLogic61 _ _ _ Shared01.fact123 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1414 : ¬(CompletelyNormalSpace (sp47)) :=
  propLogic42 _ _ fact1413 («conditional_rule.open-extension-completely-normal» (X := (sp64)))
private theorem fact1415 : ¬(TopologyByExample.BiconnectedSpace (sp47)) :=
  propLogic114 _ _ _ _ fact495 fact1412 fact1414 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp47)) (h1 := h1) (h3 := h3))
private theorem fact1416 : ¬(TopologyByExample.BiconnectedSpace (sp23)) :=
  propLogic115 _ _ _ fact1410 fact1415 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp47)))
private theorem fact1417 : ¬(Subsingleton (sp23)) :=
  propLogic3 _ _ fact1416 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp23)))
private theorem fact1418 : ¬(T1Space (sp23)) :=
  propLogic4 _ _ _ _ fact1408 fact1409 fact1417 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp23)))
private theorem fact1419 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic13 _ _ fact499 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1420 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic0 _ _ fact1419 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp23)))
private theorem fact1421 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp47)) :=
  have _h3096 : Nonempty (sp64) := condition494
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp64)))
private theorem fact1422 : ¬(TopologyByExample.ArcConnectedSpace (sp23)) :=
  propLogic12 _ _ fact1421 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp47)))
private theorem fact1423 : ¬(T2Space (sp23)) :=
  propLogic26 _ _ _ fact1407 fact1422 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp23)))
private theorem fact1424 : TopologyByExample.DSpace (sp23) :=
  propLogic15 _ _ fact498 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1425 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic13 _ _ fact500 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1426 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic12 _ _ fact501 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1427 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic97 _ _ _ fact502 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1428 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic13 _ _ fact503 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1429 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic13 _ _ fact504 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1430 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic13 _ _ fact505 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1431 : CompactSpace (sp23) :=
  propLogic15 _ _ fact506 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1432 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic13 _ _ fact507 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1433 : ¬(PrespectralSpace (sp23)) :=
  propLogic13 _ _ fact508 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1434 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic15 _ _ fact509 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1435 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic13 _ _ fact510 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1436 : ¬(IndiscreteTopology (sp23)) :=
  propLogic0 _ _ fact1435 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp23)))
private theorem fact1437 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic18 _ _ _ fact1408 fact1436 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp23)))
private theorem fact1438 : ¬(Finite (sp23)) :=
  propLogic13 _ _ fact512 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1439 : ¬(Countable (sp23)) :=
  propLogic13 _ _ fact513 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1440 : FirstCountableTopology (sp23) :=
  propLogic15 _ _ fact514 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1441 : SecondCountableTopology (sp23) :=
  propLogic15 _ _ fact515 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1442 : BaireSpace (sp23) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1443 : T0Space (sp23) :=
  propLogic15 _ _ fact517 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1444 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic42 _ _ fact1328 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1445 : Nonempty (sp57) := by
  have h3144 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  let : Nonempty TopologyByExample.NatTopScottSpace := h3144
  have h3143 : Nonempty (sp57) := inferInstance
  exact h3143
private theorem fact1446 : ¬(T1Space (sp36)) :=
  have _h3145 : Nonempty (sp57) := condition1445
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1447 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h3148 : Nonempty (sp57) := condition1445
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1448 : ¬(T2Space (sp36)) :=
  have _h3151 : Nonempty (sp57) := condition1445
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1449 : TopologyByExample.DSpace (sp36) :=
  propLogic47 _ _ fact1332 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1450 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic47 _ _ fact1333 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1451 : TopologyByExample.SoberSpace (sp36) :=
  propLogic47 _ _ fact1334 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1452 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic42 _ _ fact1335 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1453 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic42 _ _ fact1336 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1454 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic42 _ _ fact1337 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1455 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic42 _ _ fact1338 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1456 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic42 _ _ fact1339 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1457 : CompactSpace (sp36) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1458 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic42 _ _ fact1341 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1459 : ¬(PrespectralSpace (sp36)) :=
  propLogic42 _ _ fact1342 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1460 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic47 _ _ fact1343 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1461 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic42 _ _ fact1344 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1462 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h3180 : Nonempty (sp57) := condition1445
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1463 : ¬(Finite (sp36)) :=
  propLogic42 _ _ fact1346 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1464 : ¬(Countable (sp36)) :=
  propLogic42 _ _ fact1347 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1465 : FirstCountableTopology (sp36) :=
  propLogic47 _ _ fact1348 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1466 : SecondCountableTopology (sp36) :=
  propLogic47 _ _ fact1349 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1467 : BaireSpace (sp36) :=
  propLogic47 _ _ fact1350 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1468 : T0Space (sp36) :=
  propLogic47 _ _ fact1351 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1469 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic42 _ _ fact536 («conditional_rule.closed-extension-t-d» (X := (sp14)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1470 : Nonempty (sp14) := by
  have h3198 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  let : Nonempty TopologyByExample.NatTopScottSpace := h3198
  have h3197 : Nonempty (sp14) := inferInstance
  exact h3197
private theorem fact1471 : ¬(T1Space (sp1)) :=
  have _h3199 : Nonempty (sp14) := condition1470
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp14)))
private theorem fact1472 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3202 : Nonempty (sp14) := condition1470
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp14)))
private theorem fact1473 : ¬(T2Space (sp1)) :=
  have _h3205 : Nonempty (sp14) := condition1470
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp14)))
private theorem fact1474 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic42 _ _ fact541 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1475 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic42 _ _ fact543 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1476 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic42 _ _ fact545 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1477 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic95 _ _ fact546 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1478 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic96 _ _ _ fact548 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1479 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic42 _ _ fact550 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1480 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic42 _ _ fact552 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1481 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic47 _ _ fact554 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1482 : ¬(CompactSpace (sp1)) :=
  propLogic42 _ _ fact556 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1483 : LocallyCompactSpace (sp1) :=
  propLogic47 _ _ fact558 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1484 : PrespectralSpace (sp1) :=
  propLogic47 _ _ fact560 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1485 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic47 _ _ fact562 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1486 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic42 _ _ fact564 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1487 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3234 : Nonempty (sp14) := condition1470
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact1488 : ¬(Finite (sp1)) :=
  propLogic42 _ _ fact566 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1489 : Countable (sp1) :=
  propLogic47 _ _ fact568 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1490 : FirstCountableTopology (sp1) :=
  propLogic47 _ _ fact570 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1491 : SecondCountableTopology (sp1) :=
  propLogic47 _ _ fact572 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1492 : BaireSpace (sp1) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1493 : T0Space (sp1) :=
  propLogic47 _ _ fact576 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1494 : TopologyByExample.TDSpace (sp18) :=
  propLogic47 _ _ fact577 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1495 : Nonempty (sp39) := by
  have h3252 : Nonempty TopologyByExample.KhalimskyLine := condition297
  let : Nonempty TopologyByExample.KhalimskyLine := h3252
  have h3251 : Nonempty (sp39) := inferInstance
  exact h3251
private theorem fact1496 : ¬(T1Space (sp18)) :=
  have _h3253 : Nonempty (sp39) := condition1495
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1497 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h3256 : Nonempty (sp39) := condition1495
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1498 : ¬(T2Space (sp18)) :=
  have _h3259 : Nonempty (sp39) := condition1495
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1499 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic42 _ _ fact540 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1500 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic42 _ _ fact542 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1501 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic42 _ _ fact544 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1502 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic95 _ _ fact581 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1503 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic96 _ _ _ fact547 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1504 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic42 _ _ fact549 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1505 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic42 _ _ fact551 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1506 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic47 _ _ fact553 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1507 : ¬(CompactSpace (sp18)) :=
  propLogic42 _ _ fact555 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1508 : LocallyCompactSpace (sp18) :=
  propLogic47 _ _ fact557 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1509 : PrespectralSpace (sp18) :=
  propLogic47 _ _ fact559 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1510 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic47 _ _ fact561 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1511 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic42 _ _ fact563 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1512 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h3288 : Nonempty (sp39) := condition1495
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1513 : ¬(Finite (sp18)) :=
  propLogic42 _ _ fact583 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1514 : Countable (sp18) :=
  propLogic47 _ _ fact567 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1515 : FirstCountableTopology (sp18) :=
  propLogic47 _ _ fact569 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1516 : SecondCountableTopology (sp18) :=
  propLogic47 _ _ fact571 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1517 : BaireSpace (sp18) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1518 : T0Space (sp18) :=
  propLogic47 _ _ fact575 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1519 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic42 _ _ fact584 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1520 : ¬(T1Space (sp15)) :=
  have _h3305 : Nonempty (sp38) := condition663
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1521 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h3308 : Nonempty (sp38) := condition663
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1522 : ¬(T2Space (sp15)) :=
  have _h3311 : Nonempty (sp38) := condition663
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1523 : TopologyByExample.DSpace (sp15) :=
  propLogic47 _ _ fact588 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1524 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic42 _ _ fact589 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1525 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic42 _ _ fact590 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1526 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic95 _ _ fact591 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1527 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic96 _ _ _ fact592 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1528 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic42 _ _ fact593 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1529 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic42 _ _ fact594 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1530 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic47 _ _ fact595 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1531 : ¬(CompactSpace (sp15)) :=
  propLogic42 _ _ fact596 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1532 : LocallyCompactSpace (sp15) :=
  propLogic47 _ _ fact597 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1533 : PrespectralSpace (sp15) :=
  propLogic47 _ _ fact598 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1534 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic47 _ _ fact599 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1535 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic42 _ _ fact600 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1536 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h3340 : Nonempty (sp38) := condition663
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1537 : ¬(Finite (sp15)) :=
  propLogic42 _ _ fact602 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1538 : Countable (sp15) :=
  propLogic47 _ _ fact603 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1539 : FirstCountableTopology (sp15) :=
  propLogic47 _ _ fact604 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1540 : SecondCountableTopology (sp15) :=
  propLogic47 _ _ fact605 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1541 : BaireSpace (sp15) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1542 : T0Space (sp15) :=
  propLogic47 _ _ fact607 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1543 : TopologyByExample.TDSpace (sp41) :=
  propLogic47 _ _ fact608 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1544 : ¬(T1Space (sp41)) :=
  have _h3357 : Nonempty (sp63) := condition688
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1545 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h3360 : Nonempty (sp63) := condition688
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1546 : ¬(T2Space (sp41)) :=
  have _h3363 : Nonempty (sp63) := condition688
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1547 : TopologyByExample.DSpace (sp41) :=
  propLogic47 _ _ fact612 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1548 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic42 _ _ fact613 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1549 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic42 _ _ fact614 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1550 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic95 _ _ fact615 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1551 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic96 _ _ _ fact616 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1552 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic42 _ _ fact617 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1553 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic42 _ _ fact618 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1554 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic47 _ _ fact619 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1555 : ¬(CompactSpace (sp41)) :=
  propLogic42 _ _ fact620 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1556 : LocallyCompactSpace (sp41) :=
  propLogic47 _ _ fact621 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1557 : PrespectralSpace (sp41) :=
  propLogic47 _ _ fact622 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1558 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic47 _ _ fact623 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1559 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic42 _ _ fact624 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1560 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h3392 : Nonempty (sp63) := condition688
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1561 : ¬(Finite (sp41)) :=
  propLogic42 _ _ fact626 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1562 : Countable (sp41) :=
  propLogic47 _ _ fact627 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1563 : FirstCountableTopology (sp41) :=
  propLogic47 _ _ fact628 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1564 : SecondCountableTopology (sp41) :=
  propLogic47 _ _ fact629 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1565 : BaireSpace (sp41) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1566 : T0Space (sp41) :=
  propLogic47 _ _ fact631 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1567 : TopologyByExample.DSpace (sp53) :=
  propLogic70 _ _ _ Shared03.fact364 Shared03.fact149 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1568 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic70 _ _ _ Shared03.fact366 Shared03.fact169 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1569 : TopologyByExample.SoberSpace (sp53) :=
  propLogic70 _ _ _ Shared03.fact365 Shared03.fact162 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1570 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic70 _ _ _ Shared02.fact953 Shared03.fact160 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1571 : BaireSpace (sp53) :=
  propLogic70 _ _ _ Shared03.fact819 Shared03.fact137 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1572 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic13 _ _ fact662 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact1573 : ¬(T1Space (sp2)) :=
  propLogic3 _ _ fact1572 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1574 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic13 _ _ fact668 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1575 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic0 _ _ fact1574 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1576 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp17)))
private theorem fact1577 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp17)) :=
  have _h3429 : Nonempty (sp38) := condition663
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1578 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic12 _ _ fact1577 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp17)))
private theorem fact1579 : ¬(T2Space (sp2)) :=
  propLogic26 _ _ _ fact1576 fact1578 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1580 : TopologyByExample.DSpace (sp2) :=
  propLogic15 _ _ fact667 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1581 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic13 _ _ fact669 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1582 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic12 _ _ fact670 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1583 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic97 _ _ _ fact671 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1584 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic13 _ _ fact672 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1585 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic13 _ _ fact673 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1586 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic15 _ _ fact674 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1587 : CompactSpace (sp2) :=
  propLogic15 _ _ fact675 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1588 : LocallyCompactSpace (sp2) :=
  propLogic15 _ _ fact676 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1589 : PrespectralSpace (sp2) :=
  propLogic15 _ _ fact677 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1590 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic15 _ _ fact678 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1591 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic13 _ _ fact679 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1592 : PreconnectedSpace (sp2) :=
  propLogic1 _ _ fact1576 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1593 : ¬(IndiscreteTopology (sp2)) :=
  propLogic0 _ _ fact1591 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp2)))
private theorem fact1594 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic18 _ _ _ fact1592 fact1593 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1595 : ¬(Finite (sp2)) :=
  propLogic13 _ _ fact681 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1596 : Countable (sp2) :=
  propLogic15 _ _ fact682 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1597 : FirstCountableTopology (sp2) :=
  propLogic15 _ _ fact683 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1598 : SecondCountableTopology (sp2) :=
  propLogic15 _ _ fact684 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1599 : BaireSpace (sp2) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1600 : T0Space (sp2) :=
  propLogic15 _ _ fact686 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1601 : TopologyByExample.TDSpace (sp22) :=
  propLogic15 _ _ fact687 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact1602 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp43)))
private theorem fact1603 : PreconnectedSpace (sp22) :=
  propLogic1 _ _ fact1602 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1604 : TopologyByExample.HasIsolatedPoint (sp22) :=
  propLogic14 _ («conditional_rule.closed-extension-isolated-point» (X := (sp43)))
private theorem fact1605 : PreconnectedSpace (sp43) :=
  propLogic14 _ («conditional_rule.open-extension-connected» (X := (sp63)))
private theorem fact1606 : ¬(TotallyDisconnectedSpace (sp63)) :=
  propLogic61 _ _ _ Shared01.fact138 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1607 : ¬(TopologyByExample.HasDispersionPoint (sp43)) :=
  propLogic112 _ _ fact1606 («conditional_rule.open-extension-dispersion-point» (X := (sp63)))
private theorem fact1608 : ¬(CompletelyNormalSpace (sp63)) :=
  propLogic61 _ _ _ Shared01.fact123 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1609 : ¬(CompletelyNormalSpace (sp43)) :=
  propLogic42 _ _ fact1608 («conditional_rule.open-extension-completely-normal» (X := (sp63)))
private theorem fact1610 : ¬(TopologyByExample.BiconnectedSpace (sp43)) :=
  propLogic114 _ _ _ _ fact689 fact1607 fact1609 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp43)) (h1 := h1) (h3 := h3))
private theorem fact1611 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic115 _ _ _ fact1605 fact1610 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp43)))
private theorem fact1612 : ¬(Subsingleton (sp22)) :=
  propLogic3 _ _ fact1611 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp22)))
private theorem fact1613 : ¬(T1Space (sp22)) :=
  propLogic4 _ _ _ _ fact1603 fact1604 fact1612 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp22)))
private theorem fact1614 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic13 _ _ fact693 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1615 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic0 _ _ fact1614 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1616 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp43)) :=
  have _h3508 : Nonempty (sp63) := condition688
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact1617 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic12 _ _ fact1616 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp43)))
private theorem fact1618 : ¬(T2Space (sp22)) :=
  propLogic26 _ _ _ fact1602 fact1617 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1619 : TopologyByExample.DSpace (sp22) :=
  propLogic15 _ _ fact692 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1620 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic13 _ _ fact694 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1621 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic12 _ _ fact695 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1622 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic97 _ _ _ fact696 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1623 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic13 _ _ fact697 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1624 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic13 _ _ fact698 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1625 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic15 _ _ fact699 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1626 : CompactSpace (sp22) :=
  propLogic15 _ _ fact700 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1627 : LocallyCompactSpace (sp22) :=
  propLogic15 _ _ fact701 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1628 : PrespectralSpace (sp22) :=
  propLogic15 _ _ fact702 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1629 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic15 _ _ fact703 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1630 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic13 _ _ fact704 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1631 : ¬(IndiscreteTopology (sp22)) :=
  propLogic0 _ _ fact1630 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1632 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic18 _ _ _ fact1603 fact1631 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1633 : ¬(Finite (sp22)) :=
  propLogic13 _ _ fact706 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1634 : Countable (sp22) :=
  propLogic15 _ _ fact707 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1635 : FirstCountableTopology (sp22) :=
  propLogic15 _ _ fact708 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1636 : SecondCountableTopology (sp22) :=
  propLogic15 _ _ fact709 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1637 : BaireSpace (sp22) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1638 : T0Space (sp22) :=
  propLogic15 _ _ fact711 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1639 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic42 _ _ Shared00.fact910 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1640 : Nonempty (sp53) := by
  have h3556 : Nonempty TopologyByExample.NatTopScottSpace := condition467
  let : Nonempty TopologyByExample.NatTopScottSpace := h3556
  have h3555 : Nonempty (sp53) := inferInstance
  exact h3555
private theorem fact1641 : ¬(T1Space (sp30)) :=
  have _h3557 : Nonempty (sp53) := condition1640
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact1642 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3560 : Nonempty (sp53) := condition1640
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact1643 : ¬(T2Space (sp30)) :=
  have _h3563 : Nonempty (sp53) := condition1640
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact1644 : TopologyByExample.DSpace (sp30) :=
  propLogic47 _ _ fact1567 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact1645 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic47 _ _ fact1568 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact1646 : TopologyByExample.SoberSpace (sp30) :=
  propLogic47 _ _ fact1569 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact1647 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic42 _ _ Shared00.fact894 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact1648 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic47 _ _ fact1570 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact1649 : TopologyByExample.BSpace (sp30) :=
  propLogic47 _ _ Shared00.fact895 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact1650 : TopologyByExample.CSpace (sp30) :=
  propLogic47 _ _ Shared00.fact896 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact1651 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic47 _ _ Shared00.fact902 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact1652 : CompactSpace (sp30) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact1653 : LocallyCompactSpace (sp30) :=
  propLogic47 _ _ Shared00.fact907 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact1654 : PrespectralSpace (sp30) :=
  propLogic47 _ _ Shared00.fact901 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact1655 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic47 _ _ Shared00.fact899 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact1656 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic42 _ _ Shared00.fact908 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact1657 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3592 : Nonempty (sp53) := condition1640
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1658 : ¬(Finite (sp30)) :=
  propLogic42 _ _ Shared00.fact904 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact1659 : Countable (sp30) :=
  propLogic47 _ _ Shared00.fact903 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact1660 : FirstCountableTopology (sp30) :=
  propLogic47 _ _ Shared00.fact905 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact1661 : SecondCountableTopology (sp30) :=
  propLogic47 _ _ Shared00.fact909 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact1662 : BaireSpace (sp30) :=
  propLogic47 _ _ fact1571 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact1663 : T0Space (sp30) :=
  propLogic47 _ _ Shared00.fact911 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact1664 : TopologyByExample.TDSpace (sp59) :=
  propLogic47 _ _ Shared03.fact165 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1665 : ¬(T1Space (sp59)) :=
  have _h3609 : Nonempty TopologyByExample.KhalimskyLine := condition297
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1666 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h3612 : Nonempty TopologyByExample.KhalimskyLine := condition297
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1667 : ¬(T2Space (sp59)) :=
  have _h3615 : Nonempty TopologyByExample.KhalimskyLine := condition297
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1668 : TopologyByExample.DSpace (sp59) :=
  propLogic47 _ _ Shared03.fact149 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1669 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic47 _ _ Shared03.fact169 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1670 : TopologyByExample.SoberSpace (sp59) :=
  propLogic47 _ _ Shared03.fact162 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1671 : AlexandrovDiscrete (sp59) :=
  propLogic47 _ _ Shared03.fact134 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1672 : TopologyByExample.ScottTopologySpace (sp59) :=
  propLogic47 _ _ Shared03.fact160 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1673 : TopologyByExample.BSpace (sp59) :=
  propLogic47 _ _ Shared03.fact135 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1674 : TopologyByExample.CSpace (sp59) :=
  propLogic47 _ _ Shared03.fact139 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1675 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic47 _ _ Shared03.fact147 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1676 : CompactSpace (sp59) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1677 : LocallyCompactSpace (sp59) :=
  propLogic47 _ _ Shared03.fact146 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1678 : PrespectralSpace (sp59) :=
  propLogic47 _ _ Shared03.fact144 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1679 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic47 _ _ Shared03.fact140 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1680 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic42 _ _ Shared03.fact156 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1681 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h3644 : Nonempty TopologyByExample.KhalimskyLine := condition297
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1682 : ¬(Finite (sp59)) :=
  propLogic42 _ _ Shared03.fact150 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1683 : Countable (sp59) :=
  propLogic47 _ _ Shared03.fact148 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1684 : FirstCountableTopology (sp59) :=
  propLogic47 _ _ Shared03.fact151 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1685 : SecondCountableTopology (sp59) :=
  propLogic47 _ _ Shared03.fact161 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1686 : BaireSpace (sp59) :=
  propLogic47 _ _ Shared03.fact137 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1687 : T0Space (sp59) :=
  propLogic47 _ _ Shared03.fact164 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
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
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact30, fact34, fact36, fact38, fact40, fact42, fact44, fact198, fact199, fact200, fact201, fact70, fact72, fact74, fact202, fact77, fact203, fact204, fact205, fact206, fact208, fact210, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true fact30) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact42) (dec_false fact44) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact70) (dec_false fact72) (dec_true fact74) (dec_false fact202) (dec_false fact77) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_true fact208) (dec_true fact210) (dec_false fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, fact105, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_true fact222) (dec_false fact223) (dec_true fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_true fact231) (dec_true fact232) (dec_false fact233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact234, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact235, fact236, fact237, fact238, fact240, fact242, fact244, fact245, fact247, fact249, fact251, fact253, fact255, fact257, fact259, fact261, fact263, fact264, fact265, fact267, fact269, fact271, fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact240) (dec_false fact242) (dec_false fact244) (dec_false fact245) (dec_false fact247) (dec_false fact249) (dec_false fact251) (dec_true fact253) (dec_false fact255) (dec_true fact257) (dec_true fact259) (dec_false fact261) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact267) (dec_true fact269) (dec_true fact271) (dec_false fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact275, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact276, fact277, fact278, fact279, fact239, fact241, fact243, fact280, fact246, fact248, fact250, fact252, fact254, fact256, fact258, fact260, fact262, fact281, fact282, fact266, fact268, fact270, fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact239) (dec_false fact241) (dec_false fact243) (dec_false fact280) (dec_false fact246) (dec_false fact248) (dec_false fact250) (dec_true fact252) (dec_false fact254) (dec_true fact256) (dec_true fact258) (dec_false fact260) (dec_false fact262) (dec_false fact281) (dec_false fact282) (dec_false fact266) (dec_true fact268) (dec_true fact270) (dec_false fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact274, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact283, fact284, fact285, fact286, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact296, fact300, fact302, fact304, fact306, fact308, fact309, fact310, fact312, fact314, fact316, fact317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact296) (dec_false fact300) (dec_true fact302) (dec_true fact304) (dec_false fact306) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact312) (dec_true fact314) (dec_true fact316) (dec_false fact317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact319, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_true fact333) (dec_true fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_true fact341) (dec_false fact342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact343, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_true fact364) (dec_true fact365) (dec_false fact366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact367, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_true fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_true fact388) (dec_true fact389) (dec_false fact390)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact391, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_true fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_true fact412) (dec_true fact413) (dec_false fact414)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact415, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true fact416) (dec_true fact417) (dec_false fact418) (dec_false fact419) (dec_true fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_true fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_true fact437) (dec_false fact438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, fact439, realises375⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact440, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact440) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_false fact454) (dec_false fact455) (dec_true fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_true fact461) (dec_true fact462) (dec_false fact463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact464, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact465, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact465) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_true fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_false fact482) (dec_false fact483) (dec_true fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_true fact489) (dec_true fact490) (dec_false fact491)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact492, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact493, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact493) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_true fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_true fact506) (dec_false fact507) (dec_false fact508) (dec_true fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_true fact514) (dec_true fact515) (dec_false fact516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact517, realises383⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact158, fact157, fact161, fact156, fact164, fact166, fact168, fact521, fact522, fact526, fact525, fact527, fact530, fact524, fact531, fact178, fact532, fact184, fact534, fact187, fact528, fact535, fact194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact158) (dec_true fact157) (dec_true fact161) (dec_true fact156) (dec_true fact164) (dec_true fact166) (dec_true fact168) (dec_false fact521) (dec_false fact522) (dec_false fact526) (dec_false fact525) (dec_false fact527) (dec_false fact530) (dec_false fact524) (dec_false fact531) (dec_true fact178) (dec_false fact532) (dec_false fact184) (dec_false fact534) (dec_true fact187) (dec_true fact528) (dec_true fact535) (dec_false fact194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact196, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact536, fact537, fact538, fact539, fact541, fact543, fact545, fact546, fact548, fact550, fact552, fact554, fact556, fact558, fact560, fact562, fact564, fact565, fact566, fact568, fact570, fact572, fact574⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact541) (dec_false fact543) (dec_false fact545) (dec_false fact546) (dec_false fact548) (dec_false fact550) (dec_false fact552) (dec_true fact554) (dec_false fact556) (dec_true fact558) (dec_true fact560) (dec_true fact562) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_true fact568) (dec_true fact570) (dec_true fact572) (dec_false fact574)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact576, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact577, fact578, fact579, fact580, fact540, fact542, fact544, fact581, fact547, fact549, fact551, fact553, fact555, fact557, fact559, fact561, fact563, fact582, fact583, fact567, fact569, fact571, fact573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact540) (dec_false fact542) (dec_false fact544) (dec_false fact581) (dec_false fact547) (dec_false fact549) (dec_false fact551) (dec_true fact553) (dec_false fact555) (dec_true fact557) (dec_true fact559) (dec_true fact561) (dec_false fact563) (dec_false fact582) (dec_false fact583) (dec_true fact567) (dec_true fact569) (dec_true fact571) (dec_false fact573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact575, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_true fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_true fact595) (dec_false fact596) (dec_true fact597) (dec_true fact598) (dec_true fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_true fact603) (dec_true fact604) (dec_true fact605) (dec_false fact606)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact607, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_true fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_true fact619) (dec_false fact620) (dec_true fact621) (dec_true fact622) (dec_true fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_true fact627) (dec_true fact628) (dec_true fact629) (dec_false fact630)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact631, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact642, fact644, fact645, fact646, fact647, fact648, fact650, fact651, fact652, fact653, fact655, fact656, fact657, fact658⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_true fact640) (dec_true fact642) (dec_true fact644) (dec_true fact645) (dec_false fact646) (dec_true fact647) (dec_true fact648) (dec_true fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_true fact655) (dec_true fact656) (dec_true fact657) (dec_false fact658)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact659, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact660, Shared02.fact897, Shared02.fact878, Shared02.fact902, Shared02.fact868, Shared02.fact903, Shared02.fact889, fact661, Shared02.fact885, fact641, fact643, Shared02.fact867, Shared02.fact860, Shared02.fact879, Shared02.fact864, fact649, Shared02.fact881, Shared02.fact904, Shared02.fact870, fact654, Shared02.fact872, Shared02.fact888, Shared02.fact856⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact660) (dec_false Shared02.fact897) (dec_false Shared02.fact878) (dec_false Shared02.fact902) (dec_false Shared02.fact868) (dec_false Shared02.fact903) (dec_false Shared02.fact889) (dec_true fact661) (dec_true Shared02.fact885) (dec_true fact641) (dec_true fact643) (dec_true Shared02.fact867) (dec_false Shared02.fact860) (dec_true Shared02.fact879) (dec_true Shared02.fact864) (dec_true fact649) (dec_false Shared02.fact881) (dec_false Shared02.fact904) (dec_false Shared02.fact870) (dec_true fact654) (dec_true Shared02.fact872) (dec_true Shared02.fact888) (dec_false Shared02.fact856)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact892, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact662, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact662) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_true fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_true fact674) (dec_true fact675) (dec_true fact676) (dec_true fact677) (dec_true fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_true fact682) (dec_true fact683) (dec_true fact684) (dec_false fact685)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact686, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact687, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact687) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_true fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_true fact700) (dec_true fact701) (dec_true fact702) (dec_true fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_true fact708) (dec_true fact709) (dec_false fact710)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact711, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact712, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact712) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_true fact721) (dec_true fact722) (dec_true fact723) (dec_true fact724) (dec_true fact725) (dec_true fact726) (dec_true fact727) (dec_true fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_true fact732) (dec_true fact733) (dec_true fact734) (dec_false fact735)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact736, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact737, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact737) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_true fact745) (dec_true fact746) (dec_true fact747) (dec_true fact748) (dec_true fact749) (dec_true fact750) (dec_true fact751) (dec_true fact752) (dec_true fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_true fact757) (dec_true fact758) (dec_true fact759) (dec_false fact760)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact761, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact762, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact762) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_true fact775) (dec_false fact776) (dec_true fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_true fact786)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact787, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact788, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false fact788) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_true fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_true fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact813, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact814, fact815, fact816, fact817, fact818, fact820, fact819, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_true fact818) (dec_true fact820) (dec_true fact819) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_false fact826) (dec_true fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_true fact836)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact837, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact838, fact840, fact841, fact842, fact844, fact847, fact846, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact838) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_true fact844) (dec_true fact847) (dec_true fact846) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_true fact852) (dec_true fact853) (dec_true fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_true fact866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact867, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact868, fact869, fact870, fact871, fact872, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_true fact872) (dec_true fact874) (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880) (dec_true fact881) (dec_true fact882) (dec_false fact883) (dec_true fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_true fact892)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact893, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨fact29, fact28, fact52, fact894, fact843, fact873, fact845, fact47, fact49, fact60, fact62, fact69, fact66, fact68, fact59, fact884, fact82, fact58, fact86, fact91, fact96, fact99, fact865⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true fact29) (dec_true fact28) (dec_true fact52) (dec_true fact894) (dec_true fact843) (dec_true fact873) (dec_true fact845) (dec_false fact47) (dec_false fact49) (dec_false fact60) (dec_false fact62) (dec_true fact69) (dec_true fact66) (dec_true fact68) (dec_false fact59) (dec_true fact884) (dec_false fact82) (dec_false fact58) (dec_false fact86) (dec_false fact91) (dec_false fact96) (dec_false fact99) (dec_true fact865)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact104, realises629⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact895, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact895) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_true fact908) (dec_false fact909) (dec_true fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917) (dec_false fact918) (dec_true fact919)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact920, realises759⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925) (dec_true fact926) (dec_true fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_true fact932) (dec_false fact933) (dec_true fact934) (dec_false fact935) (dec_true fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_true fact941) (dec_false fact942) (dec_true fact943)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact944, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared03.fact785, Shared03.fact771, Shared03.fact777, Shared03.fact770, Shared03.fact801, Shared02.fact128, Shared02.fact126, Shared03.fact775, Shared03.fact810, Shared03.fact783, Shared03.fact786, Shared03.fact795, Shared03.fact789, Shared03.fact794, Shared03.fact782, Shared02.fact113, Shared03.fact808, Shared03.fact781, Shared03.fact803, Shared03.fact799, Shared03.fact805, Shared03.fact812, Shared02.fact110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared03.fact785) (dec_true Shared03.fact771) (dec_true Shared03.fact777) (dec_true Shared03.fact770) (dec_true Shared03.fact801) (dec_true Shared02.fact128) (dec_true Shared02.fact126) (dec_false Shared03.fact775) (dec_false Shared03.fact810) (dec_false Shared03.fact783) (dec_false Shared03.fact786) (dec_true Shared03.fact795) (dec_false Shared03.fact789) (dec_true Shared03.fact794) (dec_false Shared03.fact782) (dec_true Shared02.fact113) (dec_false Shared03.fact808) (dec_false Shared03.fact781) (dec_false Shared03.fact803) (dec_false Shared03.fact799) (dec_true Shared03.fact805) (dec_false Shared03.fact812) (dec_true Shared02.fact110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared03.fact816, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949) (dec_true fact950) (dec_true fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_true fact956) (dec_true fact957) (dec_true fact958) (dec_false fact959) (dec_true fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_true fact965) (dec_false fact966) (dec_true fact967)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact968, realises842⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_true fact989) (dec_true fact990) (dec_true fact991)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact992, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_true fact998) (dec_true fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013) (dec_true fact1014) (dec_true fact1015)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1016, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1017, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1017) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_true fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_true fact1040) (dec_true fact1041) (dec_true fact1042)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1043, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1044, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1044) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_true fact1051) (dec_true fact1052) (dec_true fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_true fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_true fact1067) (dec_true fact1068) (dec_true fact1069)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1070, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1071, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1071) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_true fact1083) (dec_false fact1084) (dec_true fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_true fact1092) (dec_true fact1093) (dec_true fact1094)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1095, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1096, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1096) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_true fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108) (dec_false fact1109) (dec_true fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_true fact1117) (dec_true fact1118) (dec_true fact1119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1120, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1121, fact1122, fact1123, fact1124, fact1125, fact1127, fact1126, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_true fact1127) (dec_true fact1126) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_true fact1132) (dec_false fact1133) (dec_true fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_true fact1141) (dec_true fact1142) (dec_true fact1143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1144, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_true fact1149) (dec_true fact1150) (dec_true fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156) (dec_false fact1157) (dec_true fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_true fact1165) (dec_true fact1166) (dec_true fact1167)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1168, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared03.fact176, Shared03.fact175, Shared03.fact191, Shared03.fact195, Shared03.fact188, fact5, Shared03.fact193, Shared03.fact172, Shared03.fact192, Shared03.fact171, Shared03.fact177, Shared03.fact185, Shared03.fact181, Shared03.fact184, Shared03.fact170, Shared03.fact178, Shared03.fact189, Shared03.fact196, Shared03.fact190, Shared03.fact187, fact207, fact209, Shared03.fact174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared03.fact176) (dec_true Shared03.fact175) (dec_false Shared03.fact191) (dec_false Shared03.fact195) (dec_true Shared03.fact188) (dec_true fact5) (dec_true Shared03.fact193) (dec_false Shared03.fact172) (dec_false Shared03.fact192) (dec_false Shared03.fact171) (dec_false Shared03.fact177) (dec_true Shared03.fact185) (dec_false Shared03.fact181) (dec_true Shared03.fact184) (dec_false Shared03.fact170) (dec_false Shared03.fact178) (dec_false Shared03.fact189) (dec_false Shared03.fact196) (dec_false Shared03.fact190) (dec_false Shared03.fact187) (dec_true fact207) (dec_true fact209) (dec_true Shared03.fact174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared03.fact194, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1169, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1169) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_true fact1181) (dec_false fact1182) (dec_true fact1183) (dec_true fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_true fact1190) (dec_true fact1191) (dec_true fact1192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1193, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1194, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1194) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_true fact1206) (dec_false fact1207) (dec_true fact1208) (dec_true fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_true fact1215) (dec_true fact1216) (dec_true fact1217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1218, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1219, fact1220, fact1221, fact1222, fact1223, fact1226, fact1227, fact1228, fact1230, fact1232, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_true fact1223) (dec_true fact1226) (dec_true fact1227) (dec_false fact1228) (dec_false fact1230) (dec_false fact1232) (dec_false fact1234) (dec_true fact1235) (dec_false fact1236) (dec_true fact1237) (dec_true fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_true fact1245) (dec_true fact1247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1248, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1249, fact1250, fact1251, fact1252, fact287, fact1225, fact1224, fact1253, fact1229, fact1231, fact1233, fact295, fact299, fact301, fact303, fact305, fact307, fact1254, fact1255, fact311, fact313, fact315, fact1246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_true fact287) (dec_true fact1225) (dec_true fact1224) (dec_false fact1253) (dec_false fact1229) (dec_false fact1231) (dec_false fact1233) (dec_true fact295) (dec_false fact299) (dec_true fact301) (dec_true fact303) (dec_false fact305) (dec_false fact307) (dec_false fact1254) (dec_false fact1255) (dec_false fact311) (dec_true fact313) (dec_true fact315) (dec_true fact1246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact318, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_true fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_true fact1276) (dec_true fact1277) (dec_true fact1278)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1279, realises952⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_true fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_true fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_true fact1300) (dec_true fact1301) (dec_true fact1302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1303, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_true fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_true fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_true fact1324) (dec_true fact1325) (dec_true fact1326)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1327, realises954⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1332) (dec_true fact1333) (dec_true fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_true fact1349) (dec_true fact1350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1351, realises955⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1352, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1352) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_true fact1374) (dec_true fact1375)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1376, realises960⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1377, fact1378, fact1380, fact1384, fact1385, fact1379, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1377) (dec_false fact1378) (dec_false fact1380) (dec_false fact1384) (dec_true fact1385) (dec_false fact1379) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_false fact1393) (dec_false fact1394) (dec_true fact1395) (dec_false fact1396) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_true fact1402) (dec_true fact1403) (dec_true fact1404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1405, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1406, fact1418, fact1420, fact1423, fact1424, fact1419, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1406) (dec_false fact1418) (dec_false fact1420) (dec_false fact1423) (dec_true fact1424) (dec_false fact1419) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_true fact1431) (dec_false fact1432) (dec_false fact1433) (dec_true fact1434) (dec_false fact1435) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_true fact1441) (dec_true fact1442)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1443, realises962⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1444, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1444) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_true fact1449) (dec_true fact1450) (dec_true fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_true fact1457) (dec_false fact1458) (dec_false fact1459) (dec_true fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_true fact1466) (dec_true fact1467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1468, realises963⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1469, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1469) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_false fact1482) (dec_true fact1483) (dec_true fact1484) (dec_true fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_true fact1489) (dec_true fact1490) (dec_true fact1491) (dec_true fact1492)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1493, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1494, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1494) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_false fact1507) (dec_true fact1508) (dec_true fact1509) (dec_true fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_true fact1514) (dec_true fact1515) (dec_true fact1516) (dec_true fact1517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1518, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_true fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_true fact1530) (dec_false fact1531) (dec_true fact1532) (dec_true fact1533) (dec_true fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1542, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_true fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_true fact1554) (dec_false fact1555) (dec_true fact1556) (dec_true fact1557) (dec_true fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1566, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared00.fact910, Shared00.fact912, Shared00.fact906, Shared00.fact913, fact1567, fact1568, fact1569, Shared00.fact894, fact1570, Shared00.fact895, Shared00.fact896, Shared00.fact902, Shared00.fact900, Shared00.fact907, Shared00.fact901, Shared00.fact899, Shared00.fact908, Shared00.fact914, Shared00.fact904, Shared00.fact903, Shared00.fact905, Shared00.fact909, fact1571⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared00.fact910) (dec_false Shared00.fact912) (dec_false Shared00.fact906) (dec_false Shared00.fact913) (dec_true fact1567) (dec_true fact1568) (dec_true fact1569) (dec_false Shared00.fact894) (dec_true fact1570) (dec_true Shared00.fact895) (dec_true Shared00.fact896) (dec_true Shared00.fact902) (dec_false Shared00.fact900) (dec_true Shared00.fact907) (dec_true Shared00.fact901) (dec_true Shared00.fact899) (dec_false Shared00.fact908) (dec_false Shared00.fact914) (dec_false Shared00.fact904) (dec_true Shared00.fact903) (dec_true Shared00.fact905) (dec_true Shared00.fact909) (dec_true fact1571)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared00.fact911, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared03.fact165, Shared03.fact167, Shared03.fact155, Shared03.fact168, Shared03.fact149, Shared03.fact169, Shared03.fact162, Shared03.fact134, Shared03.fact160, Shared03.fact135, Shared03.fact139, Shared03.fact147, Shared03.fact143, Shared03.fact146, Shared03.fact144, Shared03.fact140, Shared03.fact156, Shared03.fact154, Shared03.fact150, Shared03.fact148, Shared03.fact151, Shared03.fact161, Shared03.fact137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared03.fact165) (dec_false Shared03.fact167) (dec_false Shared03.fact155) (dec_false Shared03.fact168) (dec_true Shared03.fact149) (dec_true Shared03.fact169) (dec_true Shared03.fact162) (dec_true Shared03.fact134) (dec_true Shared03.fact160) (dec_true Shared03.fact135) (dec_true Shared03.fact139) (dec_true Shared03.fact147) (dec_false Shared03.fact143) (dec_true Shared03.fact146) (dec_true Shared03.fact144) (dec_true Shared03.fact140) (dec_false Shared03.fact156) (dec_false Shared03.fact154) (dec_false Shared03.fact150) (dec_true Shared03.fact148) (dec_true Shared03.fact151) (dec_true Shared03.fact161) (dec_true Shared03.fact137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact164, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1572, fact1573, fact1575, fact1579, fact1580, fact1574, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1572) (dec_false fact1573) (dec_false fact1575) (dec_false fact1579) (dec_true fact1580) (dec_false fact1574) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_true fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590) (dec_false fact1591) (dec_false fact1594) (dec_false fact1595) (dec_true fact1596) (dec_true fact1597) (dec_true fact1598) (dec_true fact1599)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1600, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1601, fact1613, fact1615, fact1618, fact1619, fact1614, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1601) (dec_false fact1613) (dec_false fact1615) (dec_false fact1618) (dec_true fact1619) (dec_false fact1614) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_true fact1625) (dec_true fact1626) (dec_true fact1627) (dec_true fact1628) (dec_true fact1629) (dec_false fact1630) (dec_false fact1632) (dec_false fact1633) (dec_true fact1634) (dec_true fact1635) (dec_true fact1636) (dec_true fact1637)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1638, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1639, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1639) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_true fact1644) (dec_true fact1645) (dec_true fact1646) (dec_false fact1647) (dec_true fact1648) (dec_true fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652) (dec_true fact1653) (dec_true fact1654) (dec_true fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_true fact1659) (dec_true fact1660) (dec_true fact1661) (dec_true fact1662)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1663, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1664) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_true fact1668) (dec_true fact1669) (dec_true fact1670) (dec_true fact1671) (dec_true fact1672) (dec_true fact1673) (dec_true fact1674) (dec_true fact1675) (dec_true fact1676) (dec_true fact1677) (dec_true fact1678) (dec_true fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_true fact1683) (dec_true fact1684) (dec_true fact1685) (dec_true fact1686)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1687, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
